From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: fix build with clang 16
Date: Tue, 05 Dec 2023 05:32:47 +0000
Message-ID: <272185.rc1414901931@nixpkgs.nixlore.dev>
In-Reply-To: <272185.patch.999811113f40@nixpkgs.nixlore.dev>
References: <272185@nixpkgs.nixlore.dev> <272185.patch.999811113f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272185#discussion_r1414901931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cbc/default.nix b/pkgs/applications/science/math/cbc/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ zlib bzip2 ];
>  
> +  env.CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++14";
> +

nit: add to configureFlags instead.
```nix
configureFlags = [ "-C" "--enable-static" ] ++ lib.optionals stdenv.cc.isClang [ "CXXFLAGS=-std=c++14" ];
```
