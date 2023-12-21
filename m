From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Thu, 21 Dec 2023 16:43:13 +0000
Message-ID: <275111.rc1434293134@nixpkgs.nixlore.dev>
In-Reply-To: <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1434293134
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
> @@ -9,18 +10,19 @@
>  , libXmu
>  }:
>  
> -gsmakeDerivation rec {
> +mkDerivation (self: {

I'd prefer these derivations to use `stdenv.mkDerivation`, since `pkgs/desktops/gnustep/mkDerivation.nix` looks over-engineered (see #180841 for a Qt equivalent).
