From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 07:46:49 +0000
Message-ID: <265935.rc1386138540@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386026410@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386026410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386138540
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

> It’s almost 2:30 AM here, so I need to get some sleep. 

In light of this, I'm going to commit my minor suggestion above and merge the result (you've addressed all of my concerns and this is now based on `master`).

It should be merged back to `staging-next` by the time you wake up.

Please don't hesitate to open a PR which undoes my suggested change; as long as somebody who knows using-clang-on-linux (I don't, @qyliss or @Ericson2314 probably do) signs off on it it's fine with me.
