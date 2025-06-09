From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Mon, 09 Jun 2025 20:08:27 +0000
Message-ID: <411809.rc2136421165@nixpkgs.nixlore.dev>
In-Reply-To: <411809.r2911218238@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.r2911218238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2136421165
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
> @@ -16,15 +15,34 @@ in
> [...]
>        kernelModules = [ "hid-logitech-new" ];
> +      kernelPatches.extraConfig =
> +        ''
> +          LOGIWHEELS_FF y
> +        ''
> +        + lib.optionalString cfg.enableLEDs ''
> +          LEDS_CLASS y
> +        '';

```suggestion
      kernelPatches = [
        {
          patch = null;
          extraStructuredConfig = {
            LOGIWHEELS_FF = lib.kernel.yes;
            LEDS_CLASS = lib.derivations.optionalDrvAttr cfg.enableLEDs lib.kernel.yes;
          };
        }
      ];
```
`kernelPatches` expects a list of attribute sets. The doc mentions that `extraConfig` is deprecated and suggests using `extraStructuredConfig`.
I think this change should fix the issue, but I wasn't able to verify it yet.
It tries to recompile the kernel which is gonna take some time. If anyone knows way to build that specific derivation and skipping the kernel compilation let me know.

  extra info
During build, it only validates the package.nix file and it doesn't return any errors. I assume nix-review wouldn't find this issue either.
`nix-build -A linuxPackages_latest.new-lg4ff`

However building with applying the module options returns this error:
`nixos-rebuild build-vm --fast -I nixos-config=./configuration.nix -I nixpkgs=.`
```
       … while evaluating the option `virtualisation.vmVariant.boot.kernelPatches':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `virtualisation.vmVariant.boot.kernelPatches' is not of type `list of (attribute set)'. Definition values:
       - In `/home/mk/hobby_projects/nixpkgs/nixos/modules/hardware/new-lg4ff.nix':
           {
             extraConfig = [
               ''
                 LOGIWHEELS_FF y
               ''
```
