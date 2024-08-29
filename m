From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Thu, 29 Aug 2024 04:56:15 +0000
Message-ID: <337887.rc1735567640@nixpkgs.nixlore.dev>
In-Reply-To: <337887.rc1735548928@nixpkgs.nixlore.dev>
References: <337887@nixpkgs.nixlore.dev> <337887.rc1735548928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337887#discussion_r1735567640
X-GitHub-Login: Bot-wxt1221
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

The binary file are just in build directory. Without this line, the out is empty and build fails.
