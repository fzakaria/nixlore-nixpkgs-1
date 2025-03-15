From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmountains: 2.10 -> 2.11
Date: Sat, 15 Mar 2025 15:12:30 +0000
Message-ID: <388563.rc1996960012@nixpkgs.nixlore.dev>
In-Reply-To: <388563.patch.5c71fd644710@nixpkgs.nixlore.dev>
References: <388563@nixpkgs.nixlore.dev> <388563.patch.5c71fd644710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388563#discussion_r1996960012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
> @@ -2,36 +2,42 @@
> [...]
> +  xbitmaps,
> +  libX11,
> +  imake,
> +  gccmakedep,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (final: {

Is `final` used anywhere at all? If not, let's just remove it?

If it is.. let's rename it to `finalAttrs` like everywhere else?
