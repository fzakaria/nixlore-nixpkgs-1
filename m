From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Wed, 03 Jul 2024 13:48:38 +0000
Message-ID: <288691.rc1664227210@nixpkgs.nixlore.dev>
In-Reply-To: <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1664227210
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -0,0 +1,120 @@
> [...]
> +      SKIP='
> +      multi-dimensional-arrays.sps
> +      time.sps
> +      tables-test.ikarus.sps
> +      lazy.sps
> +      '
> +    '';
> +    # doCheck = false; # for development bc rebuilds take forever

```suggestion
    # Exception in get-environment-variables: currently unsupoorted on ~s with irritant tarm64osx
    doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
```
