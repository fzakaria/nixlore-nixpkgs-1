From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/klipper: allow overriding firmware package
Date: Wed, 25 Oct 2023 16:25:13 +0000
Message-ID: <263365.rc1372031036@nixpkgs.nixlore.dev>
In-Reply-To: <263365.patch.556fd110eecd@nixpkgs.nixlore.dev>
References: <263365@nixpkgs.nixlore.dev> <263365.patch.556fd110eecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263365#discussion_r1372031036
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -125,6 +125,12 @@ in
> [...]
>                  description = lib.mdDoc "Path to firmware config which is generated using `klipper-genconf`";
>                };
> +              package = mkOption {
> +                type = types.package;
> +                default = pkgs.klipper-firmware;
> +                defaultText = lib.literalExpression "pkgs.klipper-firmware";
> +                description = lib.mdDoc "Firmware package to build for this printer.";
> +              };

```suggestion
              package = lib.mkPackageOptionMD pkgs "klipper-firmware" { };
```
