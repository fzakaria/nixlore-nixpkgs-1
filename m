From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 10:53:31 +0000
Message-ID: <305256.rc1572193134@nixpkgs.nixlore.dev>
In-Reply-To: <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572193134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
> [...]
>          composerLock = previousAttrs.composerLock or null;
>          composerNoDev = previousAttrs.composerNoDev or true;
>          composerNoPlugins = previousAttrs.composerNoPlugins or true;
>          composerNoScripts = previousAttrs.composerNoScripts or true;
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> +      passthru = (previousAttrs.passthru or {}) // {

Actually,  this will shadow `php` externally:

```
nix-repl> (stdenv.mkDerivation {name = "foo"; php = 1; passthru.php = 2;}).php
2

nix-repl> (stdenv.mkDerivation (finalAttrs: {name = "foo"; php = 1; passthru.php = 2; c = finalAttrs.php;})).c 
1
```

We should probably drop this and do `stdenvNoCC.mkDerivation ({ inherit php; } // args)` to serve as an initial value and replacing `phpDrv` with `finalAttrs.php` instead.
