From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Sat, 22 Mar 2025 12:41:33 +0000
Message-ID: <391729.rc2008764245@nixpkgs.nixlore.dev>
In-Reply-To: <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008764245
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +    ''
> +      export HOME=$(mktemp -d)
> +      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(pwd)/sandbox/miktex/bin/${system_name}-${system_cpu}
> +
> +      # high parallelism makes build unstable
> +      if (( $NIX_BUILD_CORES > 4)); then
> +        NIX_BUILD_CORES=4
> +      fi

Just do `enableParallelBuilding = false;`, if the race condition is there, it's always there regardless of the core count.
