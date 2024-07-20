From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.jam-mode: trivialBuild -> melpaBuild
Date: Sat, 20 Jul 2024 04:17:23 +0000
Message-ID: <328580.rc1685239904@nixpkgs.nixlore.dev>
In-Reply-To: <328580.rc1685237585@nixpkgs.nixlore.dev>
References: <328580@nixpkgs.nixlore.dev> <328580.rc1685237585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328580#discussion_r1685239904
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix
> @@ -20,10 +21,19 @@ trivialBuild rec {
>      runHook postUnpack
>    '';
>  
> -  meta = with lib; {
> +  patchPhase = ''

> Any reason to not use postPatch?

I guess `postPatch` is better to use in `overrideAttrs` and in the original nix expression it is better to use `patchPhase`.  Just a feeling.

> the rationale for not customizing the whole patchPhase is because a custom patch phase does not account for the patches = [ . . . ]; attribute

Oh, indeed.  My `patchPhase` does not take `patches` into account.
