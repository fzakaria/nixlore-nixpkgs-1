From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Replace /bin/sh
Date: Wed, 24 Jan 2024 18:15:33 +0000
Message-ID: <275763.rc1465364954@nixpkgs.nixlore.dev>
In-Reply-To: <275763.patch.5b9eab476e48@nixpkgs.nixlore.dev>
References: <275763@nixpkgs.nixlore.dev> <275763.patch.5b9eab476e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275763#discussion_r1465364954
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
>      bison imake which blas lapack curl tcl tk jdk tzdata
>    ] ++ lib.optionals stdenv.isDarwin [ Cocoa Foundation libobjc libcxx ];
>  
> +  prePatch = ''
> +    substituteInPlace src/unix/sys-unix.c --replace "/bin/sh" "${lib.makeBinPath [ bash ]}/bash"

Any reason not to use `${lib.getBin bash}/bin/bash` here? (In the sense that semantically `makeBinPath` is for a `:`-separated list)
