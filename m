From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Thu, 29 Aug 2024 06:11:20 +0000
Message-ID: <337887.rc1735621147@nixpkgs.nixlore.dev>
In-Reply-To: <337887.rc1735548928@nixpkgs.nixlore.dev>
References: <337887@nixpkgs.nixlore.dev> <337887.rc1735548928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337887#discussion_r1735621147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-pMsYLU9pjN2cgz7FxJJwkDHKJt1mIAuagJSBjrPUMAM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dt $out/bin wl-restart

If you remove `installPhase` completely everything works just fine.
