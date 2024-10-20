From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dbip-country-lite: move to by-name
Date: Sun, 20 Oct 2024 08:04:27 +0000
Message-ID: <349963.patch.04a6c3b4567e@nixpkgs.nixlore.dev>
In-Reply-To: <349963@nixpkgs.nixlore.dev>
References: <349963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349963/commits/04a6c3b4567e14c29dfde43c4b1a6fc213478e09
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-country-lite/package.nix | 35 +++++++++++++++++++
 pkgs/data/misc/dbip-country-lite/default.nix  | 35 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/db/dbip-country-lite/package.nix
 delete mode 100644 pkgs/data/misc/dbip-country-lite/default.nix

diff --git a/pkgs/by-name/db/dbip-country-lite/package.nix b/pkgs/by-name/db/dbip-country-lite/package.nix
new file mode 100644
index 000000000000..74f9ce977067
--- /dev/null
+++ b/pkgs/by-name/db/dbip-country-lite/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dbip-country-lite";
+  version = "2024-10";
+
+  src = fetchurl {
+    url = "https://download.db-ip.com/free/dbip-country-lite-${finalAttrs.version}.mmdb.gz";
+    hash = "sha256-MeAhfDY2jdX2WDsNGNjvH/JeCo9C1hx3PWyk8am9Ut0=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preBuild
+
+    gzip -c -d "$src" > dbip-country-lite.mmdb
+    install -Dm444 dbip-country-lite.mmdb "$out/share/dbip/dbip-country-lite.mmdb"
+
+    runHook postBuild
+  '';
+
+  passthru.mmdb = "${finalAttrs.finalPackage}/share/dbip/dbip-country-lite.mmdb";
+
+  meta = {
+    description = "Free IP to Country Lite database by DB-IP";
+    homepage = "https://db-ip.com/db/download/ip-to-country-lite";
+    license = lib.licenses.cc-by-40;
+    maintainers = with lib.maintainers; [ nickcao ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/data/misc/dbip-country-lite/default.nix b/pkgs/data/misc/dbip-country-lite/default.nix
deleted file mode 100644
index cda4a19d26c8..000000000000
--- a/pkgs/data/misc/dbip-country-lite/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "dbip-country-lite";
-  version = "2024-10";
-
-  src = fetchurl {
-    url = "https://download.db-ip.com/free/dbip-country-lite-${finalAttrs.version}.mmdb.gz";
-    hash = "sha256-MeAhfDY2jdX2WDsNGNjvH/JeCo9C1hx3PWyk8am9Ut0=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preBuild
-
-    gzip -c -d "$src" > dbip-country-lite.mmdb
-    install -Dm444 dbip-country-lite.mmdb "$out/share/dbip/dbip-country-lite.mmdb"
-
-    runHook postBuild
-  '';
-
-  passthru.mmdb = "${finalAttrs.finalPackage}/share/dbip/dbip-country-lite.mmdb";
-
-  meta = with lib; {
-    description = "Free IP to Country Lite database by DB-IP";
-    homepage = "https://db-ip.com/db/download/ip-to-country-lite";
-    license = licenses.cc-by-40;
-    maintainers = with maintainers; [ nickcao ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68d3c47aac5e..691d4554a222 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -528,8 +528,6 @@ with pkgs;
 
   databricks-sql-cli = python3Packages.callPackage ../applications/misc/databricks-sql-cli { };
 
-  dbip-country-lite = callPackage ../data/misc/dbip-country-lite { };
-
   dcgm = callPackage ../os-specific/linux/dcgm { };
 
   deck = callPackage ../by-name/de/deck/package.nix {
