From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2 cross fix
Date: Wed, 22 Nov 2023 19:13:00 +0000
Message-ID: <269238.rc1402598670@nixpkgs.nixlore.dev>
In-Reply-To: <269238.patch.626cbf7f60e1@nixpkgs.nixlore.dev>
References: <269238@nixpkgs.nixlore.dev> <269238.patch.626cbf7f60e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269238#discussion_r1402598670
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -61,6 +61,7 @@ edk2 = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pythonEnv ];
>    depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.util-linux buildPackages.bash ];
> +  buildInputs = [ libuuid ];

libuuid is aliased to util-linuxMinimal.
Do we actually need both util-linux going into depsBuildBuild and libuuid here?
