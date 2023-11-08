From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 07:39:33 +0000
Message-ID: <265935.rc1386131715@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386026410@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386026410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386131715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -191,19 +194,30 @@ in
>    sha256 = "sha256-XtykrPd5h/tsnjY1wGjzSOJ+AyyNLsfnjuOZ5Ryq9vA=";
>  })
>  
> +# Fix undefined symbol errors when building older versions with clang
> +++ optional (!atLeast11 && stdenv.cc.isClang) ./clang-genconditions.patch

> This technically isn’t a Darwin-specific problem even if it’s primarily affecting x86_64-darwin.

Okay but only Darwin needs this super-urgently.

Please consider committing my suggestion, and sending another PR to undo it after the branch-off.
