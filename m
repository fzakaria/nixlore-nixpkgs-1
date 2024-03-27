From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:40:56 +0000
Message-ID: <299250.rc1541253967@nixpkgs.nixlore.dev>
In-Reply-To: <299250.patch.3fa9cc608362@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.patch.3fa9cc608362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1541253967
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
> @@ -108,12 +108,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      alsa-utils
> -    elfutils
>      libselinux
>      libsepol
>      util-linux
>      xorg.libXdmcp
>      xorg.libXtst
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [

This one causes a rebuild because the order of the libraries is different.
