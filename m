From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 19 Jul 2024 09:49:16 +0000
Message-ID: <327653.rc1684139625@nixpkgs.nixlore.dev>
In-Reply-To: <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1684139625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -16,35 +15,110 @@
> [...]
> +  # that, see https://github.com/NixOS/nixpkgs/pull/314920. As a temporary
> +  # workaround, we use only a single program we need (and that is not part of
> +  # the stdenv).
> +  darwin-cctools-only-libtool =
> +    # Would be nice to have onlyExe builder similar to onlyBin…
> +    runCommand "darwin-cctools-only-libtool" { cctools = lib.getBin buildPackages.cctools; } ''
> +      mkdir -p -- "$out/bin"
> +      ln -s -- "$cctools/bin/libtool" "$out/bin/libtool"

```suggestion
      mkdir -p "$out/bin"
      ln -s "$cctools/bin/libtool" "$out/bin/libtool"
```
