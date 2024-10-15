From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.3.1 -> 4.3.3
Date: Tue, 15 Oct 2024 07:35:53 +0000
Message-ID: <348576.rc1800614605@nixpkgs.nixlore.dev>
In-Reply-To: <348576.rc1800528471@nixpkgs.nixlore.dev>
References: <348576@nixpkgs.nixlore.dev> <348576.rc1800528471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348576#discussion_r1800614605
X-GitHub-Login: bzizou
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

Well, actually, there's no mainProgram as `irods-icommands` is a set of command line tools: "ils, iput, iget, ..."
But for the `irods` package why not as it contains the server part (but not yet configured as a service)
