From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Fri, 13 Dec 2024 13:45:33 +0000
Message-ID: <279994.rc1883959831@nixpkgs.nixlore.dev>
In-Reply-To: <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev> <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#discussion_r1883959831
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -540,7 +566,19 @@ in
> [...]
>          This option lists files to be copied to fixed locations in the
> -        generated ISO image.
> +        main data partition of the generated ISO image.
> +      '';
> +    };
> +
> +    isoImage.bootContents = lib.mkOption {
> +      example = lib.literalExpression ''

There should be a default value
```
% NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A iso_minimal --dry-run
error:
       … while calling the 'deepSeq' builtin
         at /home/misuzu/Documents/Other/nixpkgs/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the attribute 'outPath'
         at /home/misuzu/Documents/Other/nixpkgs/lib/customisation.nix:404:13:
          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `isoImage.bootContents' was accessed but has no value defined. Try setting the option.
```
