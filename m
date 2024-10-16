From: "sjaeckel" <sjaeckel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Wed, 16 Oct 2024 09:47:54 +0000
Message-ID: <348905.rc1802764167@nixpkgs.nixlore.dev>
In-Reply-To: <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1802764167
X-GitHub-Login: sjaeckel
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

`USE_LTM` is not really required in the pkg-config file, since it's an internal option of the ltc tests.

That's a good example of what @levitte meant in https://github.com/libtom/libtomcrypt/issues/671#issuecomment-2410596838

`USE_LTM` is a _build CFLAG_, whereas `LTM_DESC` and `LTC_PTHREAD` are _user CFLAGs_
