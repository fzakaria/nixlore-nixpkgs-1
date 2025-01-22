From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Wed, 22 Jan 2025 18:17:13 +0000
Message-ID: <370232.rc1925767642@nixpkgs.nixlore.dev>
In-Reply-To: <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1925767642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -115,343 +120,343 @@ let
> [...]
> +      }
> +    );
> 
>  in
> +origAttrs:
> +let
> +  unfixed = (lib.toFunction origAttrs) { };
> +  stdenv = unfixed.stdenv or python.stdenv;

```suggestion
  stdenv = origAttrs.stdenv or python.stdenv;
```

if `origAttrs` is `{ stdenv = ...; }`, `unfixed` will be a callable equivalent to `finalAttrs: { stdenv = "..."; }`. When `origAttrs` is a function, it is impossible to specify `stdenv` as its arguments and get it out before fixing the arguments.

`buildPythonPackage.override { stdenv = ...; }` is the only possible and reasonable way to specify custom `stdenv`. That's what #271762 is for.
