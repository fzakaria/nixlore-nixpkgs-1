From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Tue, 06 May 2025 19:19:52 +0000
Message-ID: <403805.rc2076107618@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072769822@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072769822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2076107618
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -10,49 +10,58 @@
> [...]
>          --replace-fail '"-arch x86_64"' '""'
>      ''
>      + lib.optionalString stdenv.hostPlatform.isStatic ''
>        substituteInPlace \
>          binmodules/example/premake5.lua \
>          binmodules/luasocket/premake5.lua \
> -        --replace SharedLib StaticLib
> +        --replace-warn SharedLib StaticLib

Wasn't it -fail in the previous iteration? And perhaps -quiet above should also be -fail?
