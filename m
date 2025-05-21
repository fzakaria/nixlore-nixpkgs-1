From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Wed, 21 May 2025 20:29:29 +0000
Message-ID: <407728.rc2101108366@nixpkgs.nixlore.dev>
In-Reply-To: <407728.rc2101067551@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev> <407728.rc2101067551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#discussion_r2101108366
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
> @@ -97,21 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optional javaBindings "java"
> -    ++ lib.optional ocamlBindings "ocaml";
> +    ++ lib.optionals javaBindings [ "java" ]
> +    ++ lib.optionals ocamlBindings [ "ocaml" ];
>  
>    passthru = {
> -    updateScript = nix-update-script {
> -      extraArgs =

https://github.com/Mic92/nix-update/blob/main/nix_update%2Fversion%2F__init__.py#L69-L77

Basically, nix-update uses the regex capture group to pull out the version, so we still need it. We can just use [0-9]+ for the second group though to make it more lenient.
