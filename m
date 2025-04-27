From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nextflow: init module
Date: Sun, 27 Apr 2025 20:39:02 +0000
Message-ID: <402358.patch.b80ce90c61ce@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358/commits/b80ce90c61ce1c8dec0628bd857b3831372e7630
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/nextflow.nix  | 28 ++++++++++++++++++++++++++++
 pkgs/by-name/ne/nextflow/package.nix | 12 ------------
 3 files changed, 29 insertions(+), 12 deletions(-)
 create mode 100644 nixos/modules/programs/nextflow.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 616e9e6b3394..e70480230e74 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -262,6 +262,7 @@
   ./programs/nbd.nix
   ./programs/neovim.nix
   ./programs/nethoscope.nix
+  ./programs/nextflow.nix
   ./programs/nexttrace.nix
   ./programs/nh.nix
   ./programs/nix-index.nix
diff --git a/nixos/modules/programs/nextflow.nix b/nixos/modules/programs/nextflow.nix
new file mode 100644
index 000000000000..557823836d06
--- /dev/null
+++ b/nixos/modules/programs/nextflow.nix
@@ -0,0 +1,28 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.nextflow;
+in
+{
+  options.programs.nextflow = {
+    enable = lib.mkEnableOption "Nextflow";
+
+    package = lib.mkPackageOption pkgs "nextflow" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+    ];
+    services.envfs.enable = true;
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ rollf ];
+  };
+}
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 612c1c2913c1..1dcd3220ecd6 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -10,7 +10,6 @@
   gnused,
   gawk,
   coreutils,
-  bash,
   testers,
   nixosTests,
 }:
@@ -37,17 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     gradle
   ];
 
-  postPatch = ''
-    # Nextflow invokes the constant "/bin/bash" (not as a shebang) at
-    # several locations so we fix that globally. However, when running inside
-    # a container, we actually *want* "/bin/bash". Thus the global fix needs
-    # to be reverted for this specific use case.
-    substituteInPlace modules/nextflow/src/main/groovy/nextflow/executor/BashWrapperBuilder.groovy \
-      --replace-fail "['/bin/bash'," "['${bash}/bin/bash'," \
-      --replace-fail "if( containerBuilder ) {" "if( containerBuilder ) {
-                launcher = launcher.replaceFirst(\"/nix/store/.*/bin/bash\", \"/bin/bash\")"
-  '';
-
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
