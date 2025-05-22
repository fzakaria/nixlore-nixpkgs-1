From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Thu, 22 May 2025 09:21:48 +0000
Message-ID: <407728.rc2102069416@nixpkgs.nixlore.dev>
In-Reply-To: <407728.rc2101067551@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev> <407728.rc2101067551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#discussion_r2102069416
X-GitHub-Login: dtomvan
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

Ah, makes sense (well not the part where z3 has a weird version format) but yeah I guess it's needed still...
