From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:12:44 +0000
Message-ID: <357053.rc1857135284@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857135284
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/remove-signature.sh b/pkgs/development/compilers/fpc/remove-signature.sh
> @@ -1,3 +1 @@
> -source $stdenv/setup
> -
>  codesign_allocate -r -i "$1" -o "$1"

I'm unsure about this one. I don't think the `source` ever had the desired effect in the first place. It was probably throwing an error, but because the script doesn't `set -e`, it didn't cause any problems. Also, loading stdenv doesn't seem required at all for the line after.
