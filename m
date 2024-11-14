From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Thu, 14 Nov 2024 19:08:16 +0000
Message-ID: <353814.rc1842759935@nixpkgs.nixlore.dev>
In-Reply-To: <353814.patch.c7a00a0deafe@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev> <353814.patch.c7a00a0deafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#discussion_r1842759935
X-GitHub-Login: SuperSandro2000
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

How hard would it be to patch that?
