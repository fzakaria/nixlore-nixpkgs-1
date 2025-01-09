From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 09 Jan 2025 18:44:58 +0000
Message-ID: <287852.rc1909288129@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1908410090@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1908410090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1909288129
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,141 @@
> [...]
> +        export XDG_CACHE_HOME="$TMPDIR/.cache"
> +
> +        factor ${deployScript} "./${finalAttrs.vocabName}" "$out/lib/factor"
> +        cp "$TMPDIR/factor-temp"/*.image "$out/lib/factor/$vocabBaseName"
> +        runHook postBuild
> +      '';
> +
> +    __structuredAttrs = true;

Let's say if an application has `wrapMyAppsHook`, and that `wrapMyAppsHook` currently considers only the `__structuredAttrs = false` scenario, the application might fail to build / prone to errors, as `${warpMyAppsHook}/nix-support/setup-hook` will be sourced when building the application.
