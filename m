From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Sun, 25 May 2025 11:48:24 +0000
Message-ID: <401281.rc2106176140@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2106176140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_86.nix b/pkgs/development/compilers/rust/1_86.nix
> @@ -56,6 +56,13 @@ import ./default.nix
> [...]
>        })
> +
> +      # Fixes ICE in rustdoc when using `--remap-path-prefix`, shipping in Rust 1.87
> +      (fetchpatch {
> +        name = "rustdoc-fix-remap-path-prefix-ice.patch";
> +        url = "https://github.com/rust-lang/rust/commit/b14810669a805003cf6392447c08eed79441936f.patch";
> +        hash = "sha256-tAVLi3VnkSDUPJmNFn8/eyrGaybMZp1iBHqyymo1e9M=";
> +      })

Can be dropped now.
