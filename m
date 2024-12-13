From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: 0.5.0.1 -> 0.5.0.1-unstable-2024-07-28
Date: Fri, 13 Dec 2024 18:37:20 +0000
Message-ID: <358976.rc1884337334@nixpkgs.nixlore.dev>
In-Reply-To: <358976.patch.f4e154f7acce@nixpkgs.nixlore.dev>
References: <358976@nixpkgs.nixlore.dev> <358976.patch.f4e154f7acce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358976#discussion_r1884337334
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
> @@ -24,17 +24,19 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "freeorion";
>      repo = "freeorion";
> -    rev = "v${version}";
> -    sha256 = "sha256-VvTq6TcLc5BMvRTjVsZ2HA9ug3WAqFuTHIoFQ/9/zWc=";
> +    # Current `release-0.5` commit to pick up Boost and GCC 14 fixes
> +    # until another release is cut.
> +    rev = "dc3d6a4f01aa78229c419fa17b4e383f73b024e2";

By now there is `v0.5.1-rc1` tag.

According to [#](https://github.com/freeorion/freeorion/issues/5032) it could very well be that the final tag will be on the same commit, thus the same hash.
