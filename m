From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 02:37:24 +0000
Message-ID: <315251.rc1618102525@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618097115@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618097115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618102525
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -26,7 +26,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/jemalloc/jemalloc/commit/d00ecee6a8dfa90afcb1bbc0858985c17bef6559.patch";
>        hash = "sha256-N5i4IxGJ4SSAgFiq5oGRnrNeegdk2flw9Sh2mP0yl4c=";
>      })
> -  ];
> +    # Fix linking against LLVM's libc++
> +  ] ++ lib.optional (stdenv.cc.bintools.isLLVM) (fetchpatch {

Alright, moved to staging and I removed the condition. I also added a note with a link to the PR.
