From: "borisoid" <borisoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Thu, 30 Jan 2025 21:18:30 +0000
Message-ID: <375352.c2625616214@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-2625616214
X-GitHub-Login: borisoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working with this.
I don't know if you are using kde plasma though.  One overlapping thing is `networking.networkmanager.plugins`. I also have `pkgs.networkmanager_strongswan` there.
```nix
# ./plasmaNmFix/default.nix  # Module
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
# ./plasmaNmFix/overlay/default.nix  # Overlay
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
./plasmaNmFix/overlay/0003-strongswan-binary-path.patch
```nix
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
