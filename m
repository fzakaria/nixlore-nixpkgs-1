From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mldonkey: fix the build with GCC 14
Date: Fri, 10 Jan 2025 21:50:49 +0000
Message-ID: <372734.rc1911487854@nixpkgs.nixlore.dev>
In-Reply-To: <372734.rc1911278903@nixpkgs.nixlore.dev>
References: <372734@nixpkgs.nixlore.dev> <372734.rc1911278903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372734#discussion_r1911487854
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
> @@ -40,12 +41,18 @@ stdenv.mkDerivation rec {
> [...]
> -    camlp4
> -  ];
> +  nativeBuildInputs =
> +    (with ocamlPackages; [
> +      ocaml
> +      camlp4
> +    ])
> +    ++ [ wget ];

It complains without it at the beginning of the build but it appears the build succeeds anyway.

```
mldonkey> --------------------------------
mldonkey>      Checking system tools.
mldonkey> --------------------------------
mldonkey> checking for ranlib... ranlib
mldonkey> checking for gmake... no
mldonkey> checking for make... make
mldonkey> checking if make is GNU make ... yes
mldonkey> checking for bzip2... bzip2
mldonkey> checking for gzip... (cached) bzip2
mldonkey> checking for perl... perl
mldonkey> checking for rpmbuild... no
mldonkey> checking for rpm... no
mldonkey> checking for wget... no
mldonkey> wget.c: In function 'main':
mldonkey> wget.c:114:9: error: implicit declaration of function 'close'; did you mean 'pclose'? [-Wimplicit-function-declaration]
mldonkey>   114 |         close(f);
mldonkey>       |         ^~~~~
mldonkey>       |         pclose
mldonkey> wget.c:130:6: error: implicit declaration of function 'write'; did you mean 'fwrite'? [-Wimplicit-function-declaration]
mldonkey>   130 |      write(fd, buf, strlen(buf));
mldonkey>       |      ^~~~~
mldonkey>       |      fwrite
mldonkey> wget.c:132:20: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
mldonkey>   132 |     while((nread = read(fd, buf, 1)) > 0){
mldonkey>       |                    ^~~~
mldonkey>       |                    fread
mldonkey> Cannot compile wget.c
mldonkey> checking for wget... no

```
