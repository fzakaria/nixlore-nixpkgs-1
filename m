From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openresolv,dhcpcd}: mark support for OpenBSD
Date: Tue, 07 Jan 2025 01:15:45 +0000
Message-ID: <371601.rc1904793966@nixpkgs.nixlore.dev>
In-Reply-To: <371601.patch.75b4842aacfc@nixpkgs.nixlore.dev>
References: <371601@nixpkgs.nixlore.dev> <371601.patch.75b4842aacfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371601#discussion_r1904793966
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openresolv/package.nix b/pkgs/by-name/op/openresolv/package.nix
> @@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://roy.marples.name/projects/openresolv";
>      license = lib.licenses.bsd2;
>      maintainers = [ ];
> -    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
> +    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.openbsd;

Also builds on Darwin FWIW; perhaps `lib.platforms.unix` is the way to go here.
