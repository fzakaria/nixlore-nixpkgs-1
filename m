From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbabel2: -std=c++14 for code from 2016
Date: Tue, 14 May 2024 11:47:51 +0000
Message-ID: <311636.rc1599881128@nixpkgs.nixlore.dev>
In-Reply-To: <311636.patch.9579db6b02db@nixpkgs.nixlore.dev>
References: <311636@nixpkgs.nixlore.dev> <311636.patch.9579db6b02db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311636#discussion_r1599881128
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/2.nix b/pkgs/development/libraries/openbabel/2.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ zlib libxml2 eigen python3 cairo pcre ];
>  
> +  cmakeFlags = [ "-DCMAKE_CXX_STANDARD=14" ];

```suggestion
  cmakeFlags = lib.optionals stdenv.cc.isClang [
    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
  ];
```
Should we apply this to gcc as well?
