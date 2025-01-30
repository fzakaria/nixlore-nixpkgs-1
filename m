From: "borisoid" <borisoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'IPsec Settings...' button greyed out in Plasma L2TP networkmanager GUI
Date: Thu, 30 Jan 2025 21:31:09 +0000
Message-ID: <336660.c2625638063@nixpkgs.nixlore.dev>
In-Reply-To: <336660@nixpkgs.nixlore.dev>
References: <336660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336660#issuecomment-2625638063
X-GitHub-Login: borisoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working with this.
Thank you @AchmadFathoni, your PR is still not merged, so I stole a patch from there.
Also `pmasma-nm` package fix seems to be not enough, so I had to add other pieces of configuration I found somewhere on github and nixos discourse a while ago
```nix
# .../plasmaNmFix/default.nix  # Module
{ thisFlake, lib, config, pkgs, ... }: let
    thisName = "plasmaNmFix";
    this = config.${thisFlake.key}.${thisName};

    inherit (lib) mkIf mkEnableOption;
in {
    imports = [ ];

    options.${thisFlake.key}.${thisName} = {
        enable = mkEnableOption thisName;
    };

    config = mkIf this.enable {
        nixpkgs.overlays = [
            (import ./overlay)
        ];
        networking = {
            networkmanager = {
                # enable = true;
                enableStrongSwan = true;
                plugins = [
                    pkgs.networkmanager-l2tp
                    pkgs.networkmanager_strongswan
                ];
            };
        };
        services = {
            strongswan = {
                enable = true;
                secrets = [
                    "ipsec.d/ipsec.nm-l2tp.secrets"
                ];
            };
        };
    };
}
```
```nix
# .../plasmaNmFix/overlay/default.nix  # Overlay
final: prev: let
    inherit (final) replaceVars strongswan;

    kdePackages = prev.kdePackages.overrideScope overrideKdePackages;

    overrideKdePackages = final: prev: {
        plasma-nm = prev.plasma-nm.overrideAttrs overridePlasmaNm;
    };

    overridePlasmaNm = final: prev: {
        patches = prev.patches ++ [
            (replaceVars ./0003-strongswan-binary-path.patch {
                inherit strongswan;
            })
        ];
    };

in {
    inherit kdePackages;
}
```
.../plasmaNmFix/overlay/0003-strongswan-binary-path.patch
```diff
diff --git a/vpn/l2tp/l2tpipsecwidget.cpp b/vpn/l2tp/l2tpipsecwidget.cpp
index 4d8c708..c7fe964 100644
--- a/vpn/l2tp/l2tpipsecwidget.cpp
+++ b/vpn/l2tp/l2tpipsecwidget.cpp
@@ -334,7 +334,7 @@ bool L2tpIpsecWidget::hasIpsecDaemon()
         return true;
     }

-    QString ipsecBinary = QStandardPaths::findExecutable(QStringLiteral("ipsec"), QStringList() << QStringLiteral("/sbin") << QStringLiteral("/usr/sbin"));
+    QString ipsecBinary = "@strongswan@/bin/ipsec";

     // On some Linux distributions, ipsec executable has been renamed strongswan
     if (ipsecBinary.isEmpty()) {

```
My system:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/sbnwhhx7zjp45n53bkmnj4whg79aw8pq-source`
```
