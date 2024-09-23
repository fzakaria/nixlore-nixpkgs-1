From: "nanachi-gh" <nanachi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 8.2.1 -> 8.3.1
Date: Mon, 23 Sep 2024 10:11:13 +0000
Message-ID: <343874.rc1771117655@nixpkgs.nixlore.dev>
In-Reply-To: <343874.rc1770867424@nixpkgs.nixlore.dev>
References: <343874@nixpkgs.nixlore.dev> <343874.rc1770867424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343874#discussion_r1771117655
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -34,16 +34,16 @@ stdenv.mkDerivation {
> [...]
>    nativeBuildInputs = [
>      pkg-config
>      makeWrapper
>      # Ren'Py currently does not compile on Cython 3.x.
>      # See https://github.com/renpy/renpy/issues/5359
> -    python3.pkgs.cython_0
> -    python3.pkgs.setuptools
> +    python311.pkgs.cython_0

Seems like cython 2 should work. See https://github.com/renpy/renpy/issues/5359#issuecomment-1943005306 
But `python311Packages.cython` has version  `3.0.10`.
