From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Mon, 16 Jun 2025 03:41:59 +0000
Message-ID: <414036.rc2148990496@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2147387646@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2147387646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2148990496
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
>      "CXXFLAGS=-std=c++14"
>    ];
>  
> +  # Needed for cross compilation to avoid check errors
> +  # https://github.com/NixOS/nixpkgs/issues/413910
> +  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [

> you'll need to figure out how to get atf to use the cross-compiled bash in those places. maybe as simple as setting `strictDeps = true;` and adding `buildInputs = [ bash ]`.

This isn't fixed by the suggested change.

> You’ll probably also need to manually `patchShebangs --host` both `$out/bin` and `$out/libexec`.

Maybe you'll also need this.
