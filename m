From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 14:38:57 +0000
Message-ID: <272380.rc1428047242@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428044410@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428044410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428047242
X-GitHub-Login: chayleaf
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

The flag has a space in it, so it must be in `gradleFlagsArray` rather than `gradleFlags`, which can't be passed as a Nix attr and has to be set in bash code (`postConfigure` here, but it can alternatively be `postPatch` or `preBuild`)

the same is true for e.g. `mesonFlags` and `mesonFlagsArray`
