From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tint2: fix build
Date: Tue, 04 Mar 2025 17:55:56 +0000
Message-ID: <386987.rc1979947760@nixpkgs.nixlore.dev>
In-Reply-To: <386987.patch.a76d0ea42eb6@nixpkgs.nixlore.dev>
References: <386987@nixpkgs.nixlore.dev> <386987.patch.a76d0ea42eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386987#discussion_r1979947760
X-GitHub-Login: SuperSandro2000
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

substituteInPlace can edit multiple files at the same time
