From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: fix compiling for aarch64
Date: Sat, 15 Jun 2024 07:40:30 +0000
Message-ID: <317849.rc1640859674@nixpkgs.nixlore.dev>
In-Reply-To: <317849.patch.04f7ef92911d@nixpkgs.nixlore.dev>
References: <317849@nixpkgs.nixlore.dev> <317849.patch.04f7ef92911d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317849#discussion_r1640859674
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
> @@ -52,8 +56,8 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      make install DESTDIR=$out/lib
> -    makeWrapper $out/lib/quake3e.x64 $out/bin/quake3e
> -    makeWrapper $out/lib/quake3e.ded.x64 $out/bin/quake3e.ded
> +    makeWrapper $out/lib/quake3e.${arch} $out/bin/quake3e

Just FYI, here's how I did with enemy territory: https://github.com/ExpidusOS/nixpkgs/blob/ff6ba36e9a349ea2bf86470eb3c10f0c9025a22b/pkgs/by-name/et/etlegacy/package.nix#L25
