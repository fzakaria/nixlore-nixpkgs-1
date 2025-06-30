From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Mon, 30 Jun 2025 04:17:52 +0000
Message-ID: <420855.rc2174182450@nixpkgs.nixlore.dev>
In-Reply-To: <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev> <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2174182450
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
> @@ -19,10 +19,6 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace Makefile --replace "/bin/rm" "rm"
> -  '';
> -
>    nativeBuildInputs = [ xxd ];
>  
>    buildInputs = [ zlib ];

```suggestion
  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];

  makeFlags = [ 
    "CXXFLAGS_SIMD="
  ];

  preBuild = ''
    export CXXFLAGS="-std=c++14${lib.optionalString stdenv.isDarwin " -DSHM_NORESERVE=0"}"
  '';
```
