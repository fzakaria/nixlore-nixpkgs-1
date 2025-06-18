From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcode: pin chromadb at 0.6.3
Date: Wed, 18 Jun 2025 03:48:17 +0000
Message-ID: <417720.rc2153577863@nixpkgs.nixlore.dev>
In-Reply-To: <417720.rc2153550800@nixpkgs.nixlore.dev>
References: <417720@nixpkgs.nixlore.dev> <417720.rc2153550800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417720#discussion_r2153577863
X-GitHub-Login: dotlambda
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

I couldn't get them to work, see e.g. https://github.com/NixOS/nixpkgs/issues/417287.
Feel free to work on the tests.
