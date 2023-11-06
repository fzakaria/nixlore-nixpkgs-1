From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot/activation: move /run/booted-system creation into actiovation script
Date: Mon, 06 Nov 2023 15:27:21 +0000
Message-ID: <265866.patch.43ed9534bc32@nixpkgs.nixlore.dev>
In-Reply-To: <265866@nixpkgs.nixlore.dev>
References: <265866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265866/commits/43ed9534bc32614f0b8c26cf4f0d4871fece4d41
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be easily accessible for different boot style systems like NixOS-WSL.
Since the creation is earlier as before this should be save with no
regressions.
---
 nixos/modules/system/activation/activation-script.nix | 4 +++-
 nixos/modules/system/boot/stage-2-init.sh             | 4 ----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index bc0b7266ce95..c533c960dc95 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -47,8 +47,10 @@ let
       umask 0022
 
       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
-
     '' + optionalString (!onlyDry) ''
+      # Record the boot configuration.
+      [ -e /run/booted-system ] || ln -sfn "$systemConfig" /run/booted-system
+
       # Make this configuration the current configuration.
       # The readlink is there to ensure that when $systemConfig = /system
       # (which is a symlink to the store), /run/current-system is still
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a89e3d817637..1d5d3bd206fb 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -117,10 +117,6 @@ echo "running activation script..."
 $systemConfig/activate
 
 
-# Record the boot configuration.
-ln -sfn "$systemConfig" /run/booted-system
-
-
 # Run any user-specified commands.
 @shell@ @postBootCommands@
 
