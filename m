From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/klipper: allow overriding firmware package
Date: Wed, 25 Oct 2023 16:51:22 +0000
Message-ID: <263365.rc1372059828@nixpkgs.nixlore.dev>
In-Reply-To: <263365.rc1372031036@nixpkgs.nixlore.dev>
References: <263365@nixpkgs.nixlore.dev> <263365.rc1372031036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263365#discussion_r1372059828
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

Soon, there's no reason to use it anymore, but it has been the common way to do things during 23.05 in case something was going to be backported. `mkPackageOption` does not work in 23.05, in the same way that dropping `mdDoc` does not work, but that's about to change.

If you feel extra description is needed, you can set the `extraDescription` flag inside the last `{ }`. The current description should be something along the lines of

```
The klipper-firmware package to use
```
