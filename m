From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 16:15:39 +0000
Message-ID: <291129.rc1501611170@nixpkgs.nixlore.dev>
In-Reply-To: <291129.rc1501559756@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.rc1501559756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1501611170
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +  # Taken from pkgs/development/compilers/mruby; necessary so it uses `gcc` instead of `ld` for linking.
> +  # https://github.com/mruby/mruby/blob/e502fd88b988b0a8d9f31b928eb322eae269c45a/tasks/toolchains/gcc.rake#L30
> +  preBuild = "unset LD";
> +
> +  cmakeFlags = [ "-DBUILD_PRO=On" "-DBUILD_SDLGPU=On" ];
> +  enableParallelBuilding = true;
> +  dontStrip = true;

My thought was that it'd be required for the rpath patching. But I tried without it, and it didn't seem to make a difference? So I guess we can remove it until we find it's required.
