From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: 1.2.2 -> 2.0.0
Date: Mon, 18 Mar 2024 15:34:08 +0000
Message-ID: <296725.rc1528789955@nixpkgs.nixlore.dev>
In-Reply-To: <296725.rc1528782116@nixpkgs.nixlore.dev>
References: <296725@nixpkgs.nixlore.dev> <296725.rc1528782116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296725#discussion_r1528789955
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -7,25 +7,24 @@
> [...]
> -  # on HEAD (roughly 2c4e5a3), alire provides a dev/build.sh script. for now,
> -  # just use gprbuild.
>    buildPhase = ''
>      runHook preBuild
>  
> -    gprbuild -j$NIX_BUILD_CORES -P alr_env
> +    patchShebangs ./dev/build.sh
> +    ./dev/build.sh

I actually submitted a PR on the repo for this: alire-project/alire#1651. I'll apply that patch here. Was wondering if that mattered :)
