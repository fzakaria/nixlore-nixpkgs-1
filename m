From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencodetools: fix build
Date: Wed, 02 Oct 2024 09:31:04 +0000
Message-ID: <345860.rc1784124926@nixpkgs.nixlore.dev>
In-Reply-To: <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev> <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860#discussion_r1784124926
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
> -
>    nativeBuildInputs = [
>      python3

Does anything speak against
```suggestion
    (python3.withPackages (ps: with ps; [ distutils ]))
```

instead of adding the Python package as a build input below?
