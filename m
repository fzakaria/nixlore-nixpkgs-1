From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline63: fix clang build
Date: Wed, 29 Nov 2023 05:18:11 +0000
Message-ID: <270814.rc1408754406@nixpkgs.nixlore.dev>
In-Reply-To: <270814.patch.d6d41d403c98@nixpkgs.nixlore.dev>
References: <270814@nixpkgs.nixlore.dev> <270814.patch.d6d41d403c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270814#discussion_r1408754406
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation {
>       in
>         import ./readline-6.3-patches.nix patch);
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";

```suggestion
  env = lib.optionalAttrs stdenv.cc.isClang {
    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
  };
```
nit: using an attribute set won't change the derivation for `!isClang`.  (i think)
