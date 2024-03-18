From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: 1.2.2 -> 2.0.0
Date: Mon, 18 Mar 2024 16:30:59 +0000
Message-ID: <296725.rc1528885019@nixpkgs.nixlore.dev>
In-Reply-To: <296725.patch.e504a5da339a@nixpkgs.nixlore.dev>
References: <296725@nixpkgs.nixlore.dev> <296725.patch.e504a5da339a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296725#discussion_r1528885019
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -7,25 +7,27 @@
> [...]
> -  # just use gprbuild.
> +  patches = [ ./control-job-count.patch ];
> +
>    buildPhase = ''
>      runHook preBuild
>  
> -    gprbuild -j$NIX_BUILD_CORES -P alr_env
> +    patchShebangs ./dev/build.sh

nit: patchShebangs belongs i post-patch, i believe.
