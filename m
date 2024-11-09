From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sat, 09 Nov 2024 20:02:25 +0000
Message-ID: <330457.rc1835510436@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1826883649@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1826883649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1835510436
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -87,6 +92,16 @@ stdenvNoCC.mkDerivation {
>      export HOME=$PWD
>    '';
>  
> +  # if verifyTag enabled assume rev to be a tag and include it in the .git directory
> +  NIX_PREFETCH_GIT_CHECKOUT_HOOK = if verifyTag then ''

I believe I don't yet understand your suggestion.

Do you mean that the hook should be placed in it's own script and conditionally passed to `nativeBuildInputs`?
