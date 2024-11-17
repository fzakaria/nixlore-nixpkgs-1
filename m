From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Sun, 17 Nov 2024 09:35:52 +0000
Message-ID: <353814.rc1845352970@nixpkgs.nixlore.dev>
In-Reply-To: <353814.rc1842759935@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev> <353814.rc1842759935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#discussion_r1845352970
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    NODE_ENV="production" pnpm run build:etherpad
> +    runHook postBuild
> +  '';
> +
> +  # Upstream scripts uses `pnpm run prod` which is equivalent to

What do you mean by 'that'? Should I change `makeWrapper` arguments to use `pnpm` in `$out`?
