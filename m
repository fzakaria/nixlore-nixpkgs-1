From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 22:38:18 +0000
Message-ID: <378176.rc1938600350@nixpkgs.nixlore.dev>
In-Reply-To: <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1938600350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -118,39 +103,34 @@ stdenv.mkDerivation rec {
> [...]
> -    })
> -    # Fix build with miniupnpc 2.2.8
> -    # https://github.com/0ad/0ad/pull/45
> -    (fetchpatch2 {
> -      url = "https://github.com/0ad/0ad/commit/1575580bbc5278576693f3fbbb32de0b306aa27e.patch?full_index=1";
> -      hash = "sha256-iXiUYTJCWwJpb2U3P58jTV4OpyW6quofu8Jq6xNEq48=";
> -    })
> +    ./fix-build-script.patch

We could also fetch that by changing the curl user agent to something else
