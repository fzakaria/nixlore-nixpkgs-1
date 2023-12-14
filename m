From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: allow disk image build with `nix.enable=false;`
Date: Thu, 14 Dec 2023 15:18:59 +0000
Message-ID: <274248.patch.9ec30c863a8c@nixpkgs.nixlore.dev>
In-Reply-To: <274248@nixpkgs.nixlore.dev>
References: <274248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274248/commits/9ec30c863a8cf3b35d314914a6df4ef8ae505f78
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a NixOS disk image results in an error when compiled without Nix tooling,
as indicated by the use of the option `nix.enable = false;`. Disabling Nix tools through
this option not only deactivates general Nix tools but also deletes NixOS installer tools.
Consequently, an error is encountered in the `nixos/lib/make-disk-image.nix` file due to
the absence of the `nixos-install` component.

To address this issue, it is worth noting the availability of the `system.disableInstallerTools`
option, which serves the purpose of disabling installer tools specifically. Therefore, adjusting
the configuration by using `nix.enable = false;` should not interfere with the presence of NixOS
installation tools, as this can be managed separately through `system.disableInstallerTools`.

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 9ccc76a82c95..3b9453082775 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -130,7 +130,7 @@ in
     '';
   };
 
-  config = lib.mkMerge [ (lib.mkIf (config.nix.enable && !config.system.disableInstallerTools) {
+  config = lib.mkMerge [ (lib.mkIf (!config.system.disableInstallerTools) {
 
     system.nixos-generate-config.configuration = mkDefault ''
       # Edit this configuration file to define what should be installed on
