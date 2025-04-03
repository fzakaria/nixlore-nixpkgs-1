From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Thu, 03 Apr 2025 16:36:10 +0000
Message-ID: <395724.rc2027385386@nixpkgs.nixlore.dev>
In-Reply-To: <395724.patch.fb81a4ae3b00@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev> <395724.patch.fb81a4ae3b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#discussion_r2027385386
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -414,8 +427,13 @@ in
> [...]
> -          # No suitable bindist packaged yet
> -          bb.packages.ghc9101;
> +          # No armv7l bindists are available.
> +          if stdenv.buildPlatform.isAarch32 then
> +            bb.packages.ghc984
> +          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
> +            bb.packages.ghc984
> +          else

Should probably be checked whether we also need to avoid the bindist on Darwin like with e.g. 9101.
