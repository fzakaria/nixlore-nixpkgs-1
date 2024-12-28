From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: 0.5.0.1 -> 0.5.0.1-unstable-2024-07-28
Date: Sat, 28 Dec 2024 12:27:12 +0000
Message-ID: <358976.rc1898900323@nixpkgs.nixlore.dev>
In-Reply-To: <358976.rc1884337334@nixpkgs.nixlore.dev>
References: <358976@nixpkgs.nixlore.dev> <358976.rc1884337334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358976#discussion_r1898900323
X-GitHub-Login: emilazy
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

It seems like v0.5.1 has much more significant changes compared to this handful of commits on top of v0.5.0.1, and they’re currently dealing with blocking issues for the release of the former. So perhaps it still makes sense to go with this for now to fix the build while we wait for v0.5.1?
