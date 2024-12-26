From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: fixed script to generate rPackages set
Date: Thu, 26 Dec 2024 23:23:46 +0000
Message-ID: <368435.patch.76f4220bd08b@nixpkgs.nixlore.dev>
In-Reply-To: <368435@nixpkgs.nixlore.dev>
References: <368435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368435/commits/76f4220bd08b24dcf35e5a60e2b42f6e83659aec
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generate-r-packages.R | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
index fb15ec40ad22..57f55a6eb65b 100755
--- a/pkgs/development/r-modules/generate-r-packages.R
+++ b/pkgs/development/r-modules/generate-r-packages.R
@@ -16,9 +16,9 @@ locale <- Sys.setlocale(locale = "C")
 biocVersion <- BiocManager:::.version_map()
 biocVersion <- biocVersion[biocVersion$R == getRversion()[, 1:2],c("Bioc", "BiocStatus")]
 if ("release" %in% biocVersion$BiocStatus) {
-  biocVersion <-  as.numeric(as.character(biocVersion[biocVersion$BiocStatus == "release", "Bioc"]))
+  biocVersion <-  as.character(biocVersion[biocVersion$BiocStatus == "release", "Bioc"])
 } else {
-  biocVersion <-  max(as.numeric(as.character(biocVersion$Bioc)))
+  biocVersion <-  max(as.character(biocVersion$Bioc))
 }
 
 mirrorUrls <- list( bioc=paste0("http://bioconductor.org/packages/", biocVersion, "/bioc/src/contrib/")
@@ -115,4 +115,3 @@ if (mirrorType != "cran") {
 cat(toJSON(list(extraArgs=extraArgs, packages=c(pkgs, brokenPkgs)), pretty=TRUE))
 cat("\n")
 write("done", stderr())
-
