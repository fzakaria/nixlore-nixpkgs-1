From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Sun, 12 Jan 2025 17:37:25 +0000
Message-ID: <373242.rc1912499206@nixpkgs.nixlore.dev>
In-Reply-To: <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev> <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#discussion_r1912499206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -45,35 +67,43 @@ stdenv.mkDerivation rec {
> [...]
>    # Making regexp to patch-out installing of .so symlinks from Makefile is
>    # complicated, it is easier to remove them post-install.
>    postInstall =
>      ''
> -      mkdir -p $out/share/doc/${pname}
> -      cp -r configs doc/* $out/share/doc/${pname}
> +      mkdir -p $doc/share/doc/${pname}
> +      cp -r configs doc/* $doc/share/doc/${pname}

We shouldn't use pname here
