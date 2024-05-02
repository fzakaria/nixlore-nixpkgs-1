From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Thu, 02 May 2024 22:11:47 +0000
Message-ID: <308497.rc1588474977@nixpkgs.nixlore.dev>
In-Reply-To: <308497.rc1588081529@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev> <308497.rc1588081529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#discussion_r1588474977
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -151,40 +151,18 @@ stdenv.mkDerivation rec {
> [...]
>      "-Dsqlite=OFF"
> -    "-Dssl=ON"
> -    "-Dtmva=ON"
>      "-Dtmva-pymva=OFF"
>      "-Dvdt=OFF"
> -    "-Dwebgui=ON"
> -    "-Dxml=ON"
> -    "-Dxrootd=ON"

Ah okay, maybe this is a misunderstanding! There is no autoconfiguration, thanks to the flag that is already added:
```
"-Dfail-on-missing=ON"
```

So if any feature that is already enabled by default like `xrootd` can't be built, the configuration will fail. There is zero difference between the default `xrootd=ON` or a manual `xrootd=ON`, but if the defaults would change because features are deprecated that would mean it has to be manually updated here.

More on this is explained here: https://root.cern/install/build_from_source/#external-and-built-in-dependencies
