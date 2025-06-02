From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 22:13:25 +0000
Message-ID: <409736.rc2122250015@nixpkgs.nixlore.dev>
In-Reply-To: <409736.patch.20b282da75d8@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev> <409736.patch.20b282da75d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2122250015
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
> @@ -1,26 +1,40 @@
> [...]
>    # https://github.com/leptos-rs/cargo-leptos#dependencies
>    buildFeatures = [ "no_downloads" ]; # cargo-leptos will try to install missing dependencies on its own otherwise
>    doCheck = false; # Check phase tries to query crates.io
>  
> +  # Fix for C++ compiler version on darwin for wasm-opt
> +  preBuild = lib.optionalString stdenv.isDarwin ''
> +    export CRATE_CC_NO_DEFAULTS=1
> +  '';

```suggestion
```
