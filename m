From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 09:05:09 +0000
Message-ID: <354927.rc1835628261@nixpkgs.nixlore.dev>
In-Reply-To: <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835628261
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  buildInputs = [ gcc ];
> +
> +  buildPhase = ''
> +    cd $src/src
> +    mkdir -p $out/bin
> +    gcc tinyfetch.c -o $out/bin/tinyfetch

Won't that build without any optimization (which generates awful code)? Shouldn't you add `-O2` here?
