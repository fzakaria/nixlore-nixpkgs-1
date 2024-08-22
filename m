From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Thu, 22 Aug 2024 07:24:58 +0000
Message-ID: <332035.rc1726497540@nixpkgs.nixlore.dev>
In-Reply-To: <332035.patch.1f81efc8a0cc@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev> <332035.patch.1f81efc8a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1726497540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kissfft/package.nix b/pkgs/by-name/ki/kissfft/package.nix
> @@ -2,87 +2,90 @@
> [...]
>  }:
> -let
> -  py = python3.withPackages (ps: with ps; [ numpy ]);
> -  option = cond: if cond then "1" else "0";
> -in
> -stdenv.mkDerivation rec {
> +
> +assert lib.warnIf (withTools != null) "kissfft: `withTools` is unnecessary and deprecated" true;

Then just drop it instead. No need to maintain compatibility code for overrides that are likely unused
