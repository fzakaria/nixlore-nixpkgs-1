From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 13:29:44 +0000
Message-ID: <277966.rc1439028514@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1438992719@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1438992719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1439028514
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fi
> +    make
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make PREFIX=$out install

Fixed. I tried to use `configureFlags = [ "--prefix=$out" ];` but during the compiling it didn't generate the files inside the `result` folder during my tests, so I chose to not use it.
