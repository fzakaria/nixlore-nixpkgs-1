From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlc: adopt
Date: Sat, 19 Oct 2024 08:58:04 +0000
Message-ID: <349728.patch.07e7c2b2bc28@nixpkgs.nixlore.dev>
In-Reply-To: <349728@nixpkgs.nixlore.dev>
References: <349728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349728/commits/07e7c2b2bc28862130c8c257cfd3d1277451426f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlc/package.nix              | 57 +++++++++++++++++++
 .../tools/database/sqlc/default.nix           | 29 ----------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/sq/sqlc/package.nix
 delete mode 100644 pkgs/development/tools/database/sqlc/default.nix

diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
new file mode 100644
index 000000000000..c605faf4335a
--- /dev/null
+++ b/pkgs/by-name/sq/sqlc/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  sqlc,
+}:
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
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sqlc \
+      --bash <($out/bin/sqlc completion bash) \
+      --fish <($out/bin/sqlc completion fish) \
+      --zsh <($out/bin/sqlc completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = sqlc;
+    command = "sqlc version";
+    version = "v${version}";
+  };
+
+  meta = {
+    description = "Generate type-safe code from SQL";
+    homepage = "https://sqlc.dev/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "sqlc";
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
index 736cb135f8ec..2619c6431f0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18435,8 +18435,6 @@ with pkgs;
 
   sqlboiler-crdb = callPackage ../development/tools/database/sqlboiler-crdb { };
 
-  sqlc = callPackage ../development/tools/database/sqlc { };
-
   sqlcheck = callPackage ../development/tools/database/sqlcheck { };
 
   sqlcmd = callPackage ../development/tools/database/sqlcmd { };
