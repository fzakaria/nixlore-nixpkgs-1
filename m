From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sat, 03 May 2025 07:25:31 +0000
Message-ID: <403805.rc2072340633@nixpkgs.nixlore.dev>
In-Reply-To: <403805.patch.5471af1bc7b0@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.patch.5471af1bc7b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072340633
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -30,29 +34,33 @@ stdenv.mkDerivation rec {
> [...]
>        substituteInPlace \
>          binmodules/example/premake5.lua \
>          binmodules/luasocket/premake5.lua \
> -        --replace SharedLib StaticLib
> +        --replace-warn SharedLib StaticLib
>      '';
>  
> +  # We need to specify x86_64/aarch and linux/osx

We should also modify `meta.platforms` to only list the supported architecture/os combinations:
```nix
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
```
