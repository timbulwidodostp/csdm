# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# Panel Model Estimation with Cross-Sectional Dependence Use csdm With (In) R Software
install.packages("csdm")
library("csdm")
# Estimation Panel Model Estimation with Cross-Sectional Dependence Use csdm With (In) R Software
csdm = read.csv("https://raw.githubusercontent.com/timbulwidodostp/csdm/main/csdm/csdm.csv",sep = ";")
csdm_mg <- csdm(log_rgdpo ~ log_hc + log_ck + log_ngd, data = csdm, id = "id", time = "year", model = "mg")
csdm_cce <- csdm(log_rgdpo ~ log_hc + log_ck + log_ngd, data = csdm, id = "id",  time = "year", model = "cce",
csa = csdm_csa(vars = c("log_rgdpo", "log_hc", "log_ck", "log_ngd")))
csdm_dcce <- csdm(log_rgdpo ~ log_hc + log_ck + log_ngd, data = csdm, id = "id",  time = "year", model = "dcce", 
csa = csdm_csa(vars = c("log_rgdpo", "log_hc", "log_ck", "log_ngd"), lags = 3), lr = csdm_lr(type = "ardl", ylags = 1, xdlags = 0))
csdm_csardl <- csdm(log_rgdpo ~ log_hc + log_ck + log_ngd, data = csdm, id = "id",  time = "year", model = "cs_ardl",
csa = csdm_csa(vars = c("log_rgdpo", "log_hc", "log_ck", "log_ngd"), lags = 3), lr = csdm_lr(type = "ardl", ylags = 1, xdlags = 0))
csdm_mg
csdm_cce
csdm_dcce
csdm_csardl
# Panel Model Estimation with Cross-Sectional Dependence Use csdm With (In) R Software
# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# Finished