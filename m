From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: expose CMake options new in 1.14.0
Date: Sat, 20 Jan 2024 19:39:48 +0000
Message-ID: <277390.rc1460631236@nixpkgs.nixlore.dev>
In-Reply-To: <277390.patch.f8dd0700450d@nixpkgs.nixlore.dev>
References: <277390@nixpkgs.nixlore.dev> <277390.patch.f8dd0700450d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277390#discussion_r1460631236
X-GitHub-Login: AndersonTorres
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

Since we are here, use `lib.cmake*` functions (you can find them in the file lib/strings.nix)
