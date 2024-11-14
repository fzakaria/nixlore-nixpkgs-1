From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: fix rendering of example in diskSize
Date: Thu, 14 Nov 2024 17:12:28 +0000
Message-ID: <355944.patch.12afb737840b@nixpkgs.nixlore.dev>
In-Reply-To: <355944@nixpkgs.nixlore.dev>
References: <355944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355944/commits/12afb737840b0e31972007203f9f72e40a5dde6e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/disk-size-option.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/disk-size-option.nix b/nixos/modules/virtualisation/disk-size-option.nix
index 487c3adfe2b7..ea85682b0423 100644
--- a/nixos/modules/virtualisation/disk-size-option.nix
+++ b/nixos/modules/virtualisation/disk-size-option.nix
@@ -16,7 +16,7 @@ in
     virtualisation.diskSize = lib.mkOption {
       type = t.either (t.enum [ "auto" ]) t.ints.positive;
       default = if config.virtualisation.diskSizeAutoSupported then "auto" else 1024;
-      defaultText = "\"auto\" if diskSizeAutoSupported, else 1024";
+      defaultText = lib.literalExpression "if virtualisation.diskSizeAutoSupported then \"auto\" else 1024";
       description = ''
         The disk size in megabytes of the virtual machine.
       '';
