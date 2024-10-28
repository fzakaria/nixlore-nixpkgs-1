From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] druid: use mysql_jdbc directly
Date: Mon, 28 Oct 2024 13:15:13 +0000
Message-ID: <351877.patch.7876de730fab@nixpkgs.nixlore.dev>
In-Reply-To: <351877@nixpkgs.nixlore.dev>
References: <351877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351877/commits/7876de730fab6765086b8bc5cc6ad3f956f8ffed
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/druid/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index 3877d7d23a43..76101c55a26b 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  mysql_jdbc,
   extensions ? { },
   libJars ? [ ],
   nixosTests,
@@ -26,11 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xppAoKNS/qB8WVMwBPxxHbOy5uDGl3IxrCWV1T+YQkE=";
   };
 
-  mysqlConnector = fetchurl {
-    url = "mirror://maven/mysql/mysql-connector-java/5.1.48/mysql-connector-java-5.1.48.jar";
-    hash = "sha256-VuJsqqOCH1rkr0T5x09mz4uE6gFRatOAPLsOkEm27Kg=";
-  };
-
   dontBuild = true;
 
   loadExtensions = (
@@ -61,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir $out
     mv * $out
-    ${optionalString mysqlSupport "cp ${finalAttrs.mysqlConnector} $out/extensions/mysql-metadata-storage"}
+    ${optionalString mysqlSupport "ln -s ${mysql_jdbc}/share/java/mysql-connector-java.jar $out/extensions/mysql-metadata-storage"}
     ${finalAttrs.loadExtensions}
     ${finalAttrs.loadJars}
     runHook postInstall
