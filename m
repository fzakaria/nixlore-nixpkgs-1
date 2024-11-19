From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 19 Nov 2024 16:35:09 +0000
Message-ID: <357313.rc1848691813@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848635117@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848635117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1848691813
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ls -l
> +    cat ${./Cargo.lock} > Cargo.lock
> +    ls -l

Did that initially, but fails with:

```
error: failed to write /build/outlines_core-0.1.17/Cargo.lock

Caused by:
  failed to open: /build/outlines_core-0.1.17/Cargo.lock

Caused by:
  Permission denied (os error 13)
error: `cargo metadata --manifest-path Cargo.toml --format-version 1` failed with code 101
```
