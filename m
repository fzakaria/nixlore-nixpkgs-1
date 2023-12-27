From: "Bas van Dijk" <bas@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Package nixos/maintainers/scripts/ec2/create-amis.sh
Date: Wed, 27 Dec 2023 10:51:31 +0000
Message-ID: <277079.patch.4118750533d8@nixpkgs.nixlore.dev>
In-Reply-To: <277079@nixpkgs.nixlore.dev>
References: <277079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277079/commits/4118750533d8a92c6a21c37800debc1bdf9a3ce3
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the `create-nixos-amis` derivation for the
`nixos/maintainers/scripts/ec2/create-amis.sh` script such that
`nixpkgs` users can easily call this script as well to create their
own custom NixOS AMIs.
---
 nixos/maintainers/scripts/ec2/create-amis.nix | 23 +++++++++++++++++++
 nixos/maintainers/scripts/ec2/create-amis.sh  |  2 +-
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 nixos/maintainers/scripts/ec2/create-amis.nix

diff --git a/nixos/maintainers/scripts/ec2/create-amis.nix b/nixos/maintainers/scripts/ec2/create-amis.nix
new file mode 100644
index 000000000000..4173dba7c373
--- /dev/null
+++ b/nixos/maintainers/scripts/ec2/create-amis.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, runtimeShell, coreutils, awscli, jq }:
+stdenv.mkDerivation {
+  name = "create-nixos-amis";
+
+  dontUnpack = true;
+
+  installPhase =
+    ''
+      mkdir -p $out/bin
+      # Replace the nix-shell shebang with bash:
+      cat << EOF > $out/bin/create-nixos-amis
+      #!${runtimeShell}
+      export PATH="${lib.makeBinPath [coreutils awscli jq]}"
+      EOF
+      tail -n +3 ${./create-amis.sh} >> $out/bin/create-nixos-amis
+      chmod 555 $out/bin/create-nixos-amis
+    '';
+
+  meta = with lib; {
+    description = "A script to create Amazon Machine Images from NixOS systems";
+    platforms = platforms.unix;
+  };
+}
diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
index d182c5c2a479..03b48f9eef6e 100755
--- a/nixos/maintainers/scripts/ec2/create-amis.sh
+++ b/nixos/maintainers/scripts/ec2/create-amis.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p awscli -p jq -p qemu -i bash
+#!nix-shell -p awscli -p jq -i bash
 # shellcheck shell=bash
 #
 # Future Deprecation?
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ba31c6d6db2..99a0f09a61f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -124,6 +124,8 @@ with pkgs;
 
   nixpkgs-lint = callPackage ../../maintainers/scripts/nixpkgs-lint.nix { };
 
+  create-nixos-amis = callPackage ../../nixos/maintainers/scripts/ec2/create-amis.nix { };
+
   common-updater-scripts = callPackage ../common-updater/scripts.nix { };
 
   vimPluginsUpdater = callPackage ../applications/editors/vim/plugins/updater.nix {
