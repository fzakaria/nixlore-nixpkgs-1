From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 14:36:15 +0000
Message-ID: <272380.rc1428044410@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.6d3d9669766d@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.6d3d9669766d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428044410
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -131,19 +72,13 @@ stdenv.mkDerivation rec {
> [...]
> -    runHook preBuild
> -
> -    export GRADLE_USER_HOME=$(mktemp -d)
> -    gradle \
> -      --offline \
> -      --no-daemon \
> -      -PprojVersion="${version}" \
> -      -PprojVersionInfo="${version} NixOS" \

Why do you move this line?
