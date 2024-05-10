From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot.plymouth.font: escape font path
Date: Fri, 10 May 2024 19:07:21 +0000
Message-ID: <310661.patch.4f9603149590@nixpkgs.nixlore.dev>
In-Reply-To: <310661@nixpkgs.nixlore.dev>
References: <310661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310661/commits/4f96031495903a6762ea0463f31551351b107a67
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the usage of fonts whose filenames contain special
characters of various sorts.

For example, the setting
```nix
boot.plymouth.font =
  "${pkgs.noto-fonts}/share/fonts/noto/NotoSans[wdth,wght].ttf";
```

will cause a build failure, without this patch.
---
 nixos/modules/system/boot/plymouth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 4fed6335f742..68c3286b22a0 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -219,7 +219,7 @@ in
         # Fonts
         "/etc/plymouth/fonts".source = pkgs.runCommand "plymouth-initrd-fonts" {} ''
           mkdir -p $out
-          cp ${cfg.font} $out
+          cp ${escapeShellArg cfg.font} $out
         '';
         "/etc/fonts/fonts.conf".text = ''
           <?xml version="1.0"?>
