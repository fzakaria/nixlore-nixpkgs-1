From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sun, 15 Jun 2025 00:19:40 +0000
Message-ID: <412528.rc2147382985@nixpkgs.nixlore.dev>
In-Reply-To: <412528.patch.61265017a39b@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.patch.61265017a39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2147382985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -1,81 +1,110 @@
> [...]
> +  # build inputs
>    cargo,
> -  chroma-hnswlib,
> +  pkg-config,
> +  protobuf,
> +  rustc,
> +  rustPlatform,
> +  pkgs, # zstd hidden by python3Packages.zstd

Use `zstd-c` and set `zstd-c = pkgs.zstd` in `python-packages.nix`.
