From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix inconsistency in isCross condition
Date: Thu, 13 Mar 2025 09:54:29 +0000
Message-ID: <389469.rc1993159133@nixpkgs.nixlore.dev>
In-Reply-To: <389469.patch.be26b135bca2@nixpkgs.nixlore.dev>
References: <389469@nixpkgs.nixlore.dev> <389469.patch.be26b135bca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389469#discussion_r1993159133
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -7,7 +7,7 @@
>  
>  let
>    forceLibgccToBuildCrtStuff = import ./libgcc-buildstuff.nix { inherit lib stdenv; };
> -  isCross = with stdenv; targetPlatform.config != hostPlatform.config;

These really should be `lib.systems.equals`, all of them, now that I think about it.
