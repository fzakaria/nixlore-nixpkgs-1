From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: expose CMake options new in 1.14.0
Date: Fri, 26 Jan 2024 19:51:07 +0000
Message-ID: <277390.rc1468084664@nixpkgs.nixlore.dev>
In-Reply-To: <277390.rc1460631236@nixpkgs.nixlore.dev>
References: <277390@nixpkgs.nixlore.dev> <277390.rc1460631236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277390#discussion_r1468084664
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -86,6 +87,8 @@ stdenv.mkDerivation rec {
>      "-DUSE_TCMALLOC=ON"
>    ] ++ lib.optionals enableBigBoards [
>      "-DUSE_BIGGER_BOARDS_EXPENSIVE=ON"
> +  ] ++ lib.optionals enableTrtPlanCache [
> +    "-DUSE_CACHE_TENSORRT_PLAN=ON"

Adjusted, thanks for the heads up, I was unaware that these existed.
