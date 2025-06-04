From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tp_smapi: remove update script
Date: Wed, 04 Jun 2025 19:45:58 +0000
Message-ID: <414031.patch.32ddfbc9e7f3@nixpkgs.nixlore.dev>
In-Reply-To: <414031@nixpkgs.nixlore.dev>
References: <414031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414031/commits/32ddfbc9e7f3b7344ba722ca57f107bd4a4c17ff
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tp_smapi/default.nix | 20 ---------------
 pkgs/os-specific/linux/tp_smapi/update.nix  | 28 ---------------------
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/tp_smapi/update.nix

diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
index 0c80a69f4888..90cdbeafca6a 100644
--- a/pkgs/os-specific/linux/tp_smapi/default.nix
+++ b/pkgs/os-specific/linux/tp_smapi/default.nix
@@ -4,13 +4,6 @@
   fetchFromGitHub,
   fetchpatch,
   kernel,
-  writeScript,
-  coreutils,
-  gnugrep,
-  jq,
-  curl,
-  common-updater-scripts,
-  runtimeShell,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,19 +46,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = import ./update.nix {
-    inherit
-      lib
-      writeScript
-      coreutils
-      gnugrep
-      jq
-      curl
-      common-updater-scripts
-      runtimeShell
-      ;
-  };
-
   meta = {
     description = "IBM ThinkPad hardware functions driver";
     homepage = "https://github.com/linux-thinkpad/tp_smapi";
diff --git a/pkgs/os-specific/linux/tp_smapi/update.nix b/pkgs/os-specific/linux/tp_smapi/update.nix
deleted file mode 100644
index 8b6fde3c0eaa..000000000000
--- a/pkgs/os-specific/linux/tp_smapi/update.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  writeScript,
-  coreutils,
-  curl,
-  gnugrep,
-  jq,
-  common-updater-scripts,
-  runtimeShell,
-}:
-
-writeScript "update-tp_smapi" ''
-  #!${runtimeShell}
-  PATH=${
-    lib.makeBinPath [
-      common-updater-scripts
-      coreutils
-      curl
-      gnugrep
-      jq
-    ]
-  }
-
-  tags=`curl -s https://api.github.com/repos/evgeni/tp_smapi/tags`
-  latest_tag=`echo $tags | jq -r '.[] | .name' | grep -oP "^tp-smapi/\K.*" | sort --version-sort | tail -1`
-
-  update-source-version linuxPackages.tp_smapi "$latest_tag"
-''
