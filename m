From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sqlc: move to by-name
Date: Mon, 28 Oct 2024 02:20:22 +0000
Message-ID: <351796.patch.2cb5b0480c80@nixpkgs.nixlore.dev>
In-Reply-To: <351796@nixpkgs.nixlore.dev>
References: <351796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351796/commits/2cb5b0480c800dc07b02a939832eced00cc68fee
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlc/package.nix              | 29 +++++++++++++++++++
 .../tools/database/sqlc/default.nix           | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/sq/sqlc/package.nix
 delete mode 100644 pkgs/development/tools/database/sqlc/default.nix

diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
new file mode 100644
index 000000000000..4ec22b7dfc84
--- /dev/null
+++ b/pkgs/by-name/sq/sqlc/package.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+let
+  version = "1.27.0";
+in
+buildGoModule {
+  pname = "sqlc";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "sqlc-dev";
+    repo = "sqlc";
+    rev = "v${version}";
+    hash = "sha256-wxQ+YPsDX0Z6B8whlQ/IaT2dRqapPL8kOuFEc6As1rU=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-ndOw3uShF5TngpxYNumoK3H3R9v4crfi5V3ZCoSqW90=";
+
+  subPackages = [ "cmd/sqlc" ];
+
+  meta = {
+    description = "Generate type-safe code from SQL";
+    mainProgram = "sqlc";
+    homepage = "https://sqlc.dev/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/database/sqlc/default.nix b/pkgs/development/tools/database/sqlc/default.nix
deleted file mode 100644
index 4ec22b7dfc84..000000000000
--- a/pkgs/development/tools/database/sqlc/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-let
-  version = "1.27.0";
-in
-buildGoModule {
-  pname = "sqlc";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "sqlc-dev";
-    repo = "sqlc";
-    rev = "v${version}";
-    hash = "sha256-wxQ+YPsDX0Z6B8whlQ/IaT2dRqapPL8kOuFEc6As1rU=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-ndOw3uShF5TngpxYNumoK3H3R9v4crfi5V3ZCoSqW90=";
-
-  subPackages = [ "cmd/sqlc" ];
-
-  meta = {
-    description = "Generate type-safe code from SQL";
-    mainProgram = "sqlc";
-    homepage = "https://sqlc.dev/";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c39a5cd60f6..3664b3f40ba4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18383,8 +18383,6 @@ with pkgs;
 
   sqlboiler-crdb = callPackage ../development/tools/database/sqlboiler-crdb { };
 
-  sqlc = callPackage ../development/tools/database/sqlc { };
-
   sqlcheck = callPackage ../development/tools/database/sqlcheck { };
 
   sqlcmd = callPackage ../development/tools/database/sqlcmd { };
