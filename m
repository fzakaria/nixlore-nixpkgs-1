From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcode: pin chromadb at 0.6.3
Date: Wed, 18 Jun 2025 03:11:34 +0000
Message-ID: <417720.rc2153550800@nixpkgs.nixlore.dev>
In-Reply-To: <417720.patch.18830986a55b@nixpkgs.nixlore.dev>
References: <417720@nixpkgs.nixlore.dev> <417720.patch.18830986a55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417720#discussion_r2153550800
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -1,14 +1,55 @@
> [...]
> +          protobuf
> +          rustc
> +          rustPlatform.cargoSetupHook
> +        ];
> +        dependencies = old.dependencies ++ [
> +          self.chroma-hnswlib
> +        ];
> +        doCheck = false;

The prior `_0` package had checks (except on arm linux).

Ideally we'd keep them.

What's the reason for dropping them here?
