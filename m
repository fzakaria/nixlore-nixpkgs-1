From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencodetools: fix build
Date: Wed, 02 Oct 2024 10:27:00 +0000
Message-ID: <345860.rc1784272622@nixpkgs.nixlore.dev>
In-Reply-To: <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev> <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860#discussion_r1784272622
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bencodetools/default.nix b/pkgs/development/libraries/bencodetools/default.nix
> @@ -21,12 +22,14 @@ stdenv.mkDerivation rec {
>        --replace 'python_install_option=""' 'python_install_option="--prefix=$out"'
>    '';
>  
> -  enableParallelBuilding = true;

This is not default-on in the base `stdenv.mkDerivation`. If you need to turn this off for some reason, please make it explicitly `enableParallelBuilding = false` and add a comment with an explanation. As is, this gets rid of parallelism:

```
build flags: -j2 SHELL=/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash
```
->
```
build flags: SHELL=/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash
```
