From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix for disk image building issue
Date: Wed, 13 Dec 2023 09:55:11 +0000
Message-ID: <273944.patch.24f0ba0abeeb@nixpkgs.nixlore.dev>
In-Reply-To: <273944@nixpkgs.nixlore.dev>
References: <273944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273944/commits/24f0ba0abeebfda425d2b25989e10860c4c6b948
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building nixos disk image throws error, when compiled without nix
tooling i.e.

  nix.enable = false;

When nix tools are disbaled using above option, it disables nixos installer
tools also. So nixos/lib/make-disk-image.nix file gives error as
nixos-install is not found.

There is an option 'system.disableInstallerTools' available to disable installer tools, so nix.enable
should not remove nixos installation tools.

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 nixos/modules/installer/tools/tools.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 1e36d10b391f..f6a06e10dec4 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -122,8 +122,7 @@ in
     '';
   };
 
-  config = lib.mkIf (config.nix.enable && !config.system.disableInstallerTools) {
-
+  config = lib.mkIf (!config.system.disableInstallerTools) {
     system.nixos-generate-config.configuration = mkDefault ''
       # Edit this configuration file to define what should be installed on
       # your system.  Help is available in the configuration.nix(5) man page
