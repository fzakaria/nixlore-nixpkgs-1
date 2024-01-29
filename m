From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 17:19:30 +0000
Message-ID: <283592.rc1469945538@nixpkgs.nixlore.dev>
In-Reply-To: <283592.rc1469137601@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.rc1469137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1469945538
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,37 +1,67 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.Cocoa
> +      darwin.stubs.setfile
> +    ];
> +
> +  buildPhase = if stdenv.isDarwin
> +    then ''
> +      runHook preBuild

`buildPhase = null` preserves the original one, while `buildPhase = ""` empties it.
