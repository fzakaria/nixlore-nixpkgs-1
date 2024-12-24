From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vivid: init module
Date: Tue, 24 Dec 2024 13:48:03 +0000
Message-ID: <345656.rc1896764751@nixpkgs.nixlore.dev>
In-Reply-To: <345656.rc1896439125@nixpkgs.nixlore.dev>
References: <345656@nixpkgs.nixlore.dev> <345656.rc1896439125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345656#discussion_r1896764751
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vivid.nix b/nixos/modules/programs/vivid.nix
> @@ -0,0 +1,63 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    programs =
> +      let
> +        interactiveShellInit = lib.mkAfter ''
> +          export LS_COLORS="$(${lib.getExe cfg.package} generate ${cfg.theme})"
> +        '';
> +        enableLsColors = lib.mkForce false;

Assertions are working:
```
-- sandbox.nix
{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  programs = {
    vivid.enable = true;
    bash.enableLsColors = true;
    zsh.enableLsColors = false;
  };

  system.stateVersion = "25.05";
}
```
gives:
```
$  nix-build './nixos' -A vm -I nixos-config=./sandbox.nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixos-vm'
         whose name attribute is located at /home/black/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-vm'
         at /home/black/nixpkgs/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … while evaluating the option `virtualisation.vmVariant.system.build.toplevel':

       … while evaluating definitions from `/home/black/nixpkgs/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - `programs.vivid.enable` is incompatible with `programs.bash.enableLsColors`.
```
