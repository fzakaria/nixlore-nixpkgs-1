From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.3.1 -> 4.3.3
Date: Tue, 15 Oct 2024 06:26:52 +0000
Message-ID: <348576.rc1800528471@nixpkgs.nixlore.dev>
In-Reply-To: <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
References: <348576@nixpkgs.nixlore.dev> <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348576#discussion_r1800528471
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -1,89 +1,172 @@
> [...]
> +        "-DCMAKE_INSTALL_PREFIX=${stdenv.out}"
> +        "-DIRODS_DIR=${irods}/lib/irods/cmake"
> +        "-DCMAKE_EXE_LINKER_FLAGS=-Wl,-rpath,${irods}/lib"
> +        "-DCMAKE_MODULE_LINKER_FLAGS=-Wl,-rpath,${irods}/lib"
> +        "-DCMAKE_SHARED_LINKER_FLAGS=-Wl,-rpath,${irods}/lib"
> +      ];
> +
> +      meta = common.meta // {

Isn't this missing `meta.mainProgram` ?
