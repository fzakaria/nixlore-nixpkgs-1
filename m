From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 02:33:21 +0000
Message-ID: <315251.rc1618097115@nixpkgs.nixlore.dev>
In-Reply-To: <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618097115
X-GitHub-Login: paparodeo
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

i think the patch can be applied unconditionally, and needs a comment to remove on next update as well as a link to `https://github.com/jemalloc/jemalloc/pull/2348`. tho, the condition will allow the change to go to master rather than staging.

and as noted previously, the condition is not correct, it needs to reference `libcxx` somehow, as shown below.

```suggestion
  ] ++ lib.optional (stdenv.cc.libcxx.isLLVM or false) (fetchpatch {
```

as that will work correctly for `libcxxStdenv`
