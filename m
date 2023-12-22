From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Fri, 22 Dec 2023 13:31:23 +0000
Message-ID: <275111.rc1435059058@nixpkgs.nixlore.dev>
In-Reply-To: <275111.rc1434293134@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.rc1434293134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1435059058
X-GitHub-Login: dblsaiko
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

Works for me. I left it because iirc that's what KDE packages do too and it technically reduces code duplication. But yeah it's not really worth it for such a small package set.

Similarly, what do you think about the stdenv alias (in default.nix)?
