From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibutils: fix cross compilation
Date: Fri, 08 Dec 2023 06:29:23 +0000
Message-ID: <270556.rc1419979215@nixpkgs.nixlore.dev>
In-Reply-To: <270556.rc1407498227@nixpkgs.nixlore.dev>
References: <270556@nixpkgs.nixlore.dev> <270556.rc1407498227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270556#discussion_r1419979215
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bibutils/default.nix b/pkgs/tools/misc/bibutils/default.nix
> @@ -18,13 +18,20 @@ stdenv.mkDerivation rec {
>        --replace '-Wl,-soname,$(SONAME)' ""
>    '';
>  
> +  configurePlatforms = [ ];

For me that's clear enough, but a comment may always be helpful.

In general this means 'this is not an actual autoconf generated configure script'.
