From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Tue, 12 Mar 2024 00:42:32 +0000
Message-ID: <295155.rc1520627416@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1520627416
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -146,9 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --prefix PATH : ${lib.makeBinPath [binutils-unwrapped harec qbe]}
>    '';
>  
> -  setupHook = ./setup-hook.sh;
> -
>    passthru = {
> +    hook = callPackage ./hook.nix { hare = finalAttrs.finalPackage; };

i expect passthru attributes don't get spliced, which could explain why cross compiling doesn't work (`hare.hook` would represent the derivation built for the host platform, regardless of which `nativeBuildInputs`/`buildInputs` set you reference it from).

i'm not sure the proper fix. possibly some amount of `lib.mkScope`, `lib.recurseIntoAttrs`, or making the `hare` package itself function as the setup hook (with some `dontHareConfigure` option to disable it). i'll poke around at how meson does this.
