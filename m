From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opensfm: fix build, fixup, add maintainer pbsds
Date: Mon, 12 May 2025 14:55:14 +0000
Message-ID: <406414.rc2084873571@nixpkgs.nixlore.dev>
In-Reply-To: <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
References: <406414@nixpkgs.nixlore.dev> <406414.patch.95a230e3bb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406414#discussion_r2084873571
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -64,16 +66,25 @@ buildPythonPackage rec {
> [...]
>      cmake
>      pkg-config
>      sphinx
>    ];
> +
>    buildInputs = [
> -    ceres'
> +    (lib.getDev ceres-solver)

Actually, even this shouldn't be necessary, because `mkDerivation` applies `getDev` to `*Inputs`
