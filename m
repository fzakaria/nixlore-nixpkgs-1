From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: expose CMake options new in 1.14.0
Date: Sun, 28 Jan 2024 01:08:08 +0000
Message-ID: <277390.rc1468704086@nixpkgs.nixlore.dev>
In-Reply-To: <277390.patch.f8dd0700450d@nixpkgs.nixlore.dev>
References: <277390@nixpkgs.nixlore.dev> <277390.patch.f8dd0700450d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277390#discussion_r1468704086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -67,25 +68,27 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DNO_GIT_REVISION=ON"
> +    (lib.cmakeBool "NO_GIT_REVISION" true)
>    ] ++ lib.optionals enableAVX2 [
> -    "-DUSE_AVX2=ON"
> +    (lib.cmakeBool "USE_AVX2" true)
>    ] ++ lib.optionals (backend == "eigen") [
> -    "-DUSE_BACKEND=EIGEN"
> +    (lib.cmakeFeature "USE_BACKEND" "EIGEN")

As far as I remember, CMake is case-insensitive.

Nonetheless, you can write:

```suggestion
    (lib.cmakeFeature "USE_BACKEND" (lib.toUpper backend))
```

and remove that truckload of backend tests
