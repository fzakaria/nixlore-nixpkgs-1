From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: optimize evaluation of appBuildDeps
Date: Mon, 26 May 2025 20:22:56 +0000
Message-ID: <410782.rc2107825210@nixpkgs.nixlore.dev>
In-Reply-To: <410782.rc2106331655@nixpkgs.nixlore.dev>
References: <410782@nixpkgs.nixlore.dev> <410782.rc2106331655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410782#discussion_r2107825210
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -105,9 +105,11 @@ let
> [...]
>          pkg:
>          builtins.filter lib.isDerivation ((pkg.buildInputs or [ ]) ++ (pkg.propagatedBuildInputs or [ ]));
> -      collect = pkg: lib.unique ([ pkg ] ++ deps pkg ++ builtins.concatMap collect (deps pkg));
> +      collect = pkg: [ pkg ] ++ deps pkg ++ builtins.concatMap collect (deps pkg);
>      in
> -    builtins.concatMap collect appRuntimeDeps;
> +    lib.uniqueBy (e: builtins.unsafeDiscardStringContext e.outPath) (
> +      lib.concatMap collect appRuntimeDeps

Switched to `genericClosure` as it performs much better even.
