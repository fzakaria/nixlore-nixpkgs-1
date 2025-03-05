From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tint2: fix build
Date: Wed, 05 Mar 2025 00:17:26 +0000
Message-ID: <386987.rc1980461221@nixpkgs.nixlore.dev>
In-Reply-To: <386987.rc1979947760@nixpkgs.nixlore.dev>
References: <386987@nixpkgs.nixlore.dev> <386987.rc1979947760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386987#discussion_r1980461221
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
> @@ -78,6 +78,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> +    substituteInPlace src/tint2conf/CMakeLists.txt \
> +      --replace-fail "RSVG_LIBRARIES} )" "RSVG_LIBRARIES} m)"
> +
>      for f in ./src/launcher/apps-common.c \
>               ./src/launcher/icon-theme-common.c
>      do

Thanks, it was like this forever, but I cleaned it up.
