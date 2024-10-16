From: "deldotbrain" <deldotbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Wed, 16 Oct 2024 15:55:25 +0000
Message-ID: <348905.rc1803391638@nixpkgs.nixlore.dev>
In-Reply-To: <348905.rc1802764167@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.rc1802764167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1803391638
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
> @@ -21,20 +21,29 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  outputs = [ "out" "dev" ];
>  
>    postPatch = ''
>      substituteInPlace makefile.shared --replace "LIBTOOL:=glibtool" "LIBTOOL:=libtool"
>    '';
>  
> +  env.CONFIG_CFLAGS = "-DUSE_LTM -DLTM_DESC -DLTC_PTHREAD";

Oh, I didn't realize that `USE_LTM` was internal. I just knew that the brute force approach of propagating all the flags worked. :upside_down_face:

I just force pushed and split `CONFIG_CFLAGS` into `BUILD_CFLAGS` and `USER_CFLAGS`.
