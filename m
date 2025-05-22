From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: fix build with gcc 14
Date: Thu, 22 May 2025 01:52:31 +0000
Message-ID: <409577.rc2101468538@nixpkgs.nixlore.dev>
In-Reply-To: <409577.patch.c06a4060f2a5@nixpkgs.nixlore.dev>
References: <409577@nixpkgs.nixlore.dev> <409577.patch.c06a4060f2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409577#discussion_r2101468538
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
> @@ -38,6 +39,14 @@ stdenv.mkDerivation {
>      "--with-ngspice=${lib.getBin ngspice}/bin/ngspice"
>    ];
>  
> +  patches = [
> +    # fix compilation with GCC 14: Declare UDrawXAt in prototypes.h
> +    (fetchpatch2 {
> +      url = "https://patch-diff.githubusercontent.com/raw/RTimothyEdwards/XCircuit/pull/18.patch?full_index=1";

Please vendor the patch. The PR is still open https://github.com/RTimothyEdwards/XCircuit/pull/18

https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
