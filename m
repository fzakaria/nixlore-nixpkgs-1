From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix inconsistency in isCross condition
Date: Thu, 13 Mar 2025 10:33:32 +0000
Message-ID: <389469.rc1993228971@nixpkgs.nixlore.dev>
In-Reply-To: <389469.rc1993159133@nixpkgs.nixlore.dev>
References: <389469@nixpkgs.nixlore.dev> <389469.rc1993159133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389469#discussion_r1993228971
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -7,7 +7,7 @@
>  
>  let
>    forceLibgccToBuildCrtStuff = import ./libgcc-buildstuff.nix { inherit lib stdenv; };
> -  isCross = with stdenv; targetPlatform.config != hostPlatform.config;

Sure, but I don't want to let this single line change scope creep into doing a treewide update.
I've replaced things inside gcc, a simple rebuild of `nix-build -A gcc` was a no-op, but I'm not sure how to test this properly.
