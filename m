From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: substitute --replace with --replace-fail
Date: Sat, 02 Nov 2024 21:52:08 +0000
Message-ID: <337283.rc1826860243@nixpkgs.nixlore.dev>
In-Reply-To: <337283.patch.a5868d590bfd@nixpkgs.nixlore.dev>
References: <337283@nixpkgs.nixlore.dev> <337283.patch.a5868d590bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337283#discussion_r1826860243
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>      sed -i unit-tests/Makefile \
>        -e '/deptgt-delete_on_error/d' \
>        -e '/shell-ksh/d'
> -    substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
> +    substituteInPlace unit-tests/opt-chdir.exp --replace-fail "File name" "Filename"

This substitute fails on Linux.
