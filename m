From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 09 Jan 2025 18:05:56 +0000
Message-ID: <287852.rc1909243384@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1908410090@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1908410090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1909243384
X-GitHub-Login: wolfgangwalther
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

> Using these setup hooks (or packages that provide such setup hooks) as part of `mkFactorApplication`'s `nativeBuildInputsl` will result in build failure or surprising behavior if only `__structuredAttrs = true` is supported.

I don't quite follow here - which surprising behavior do you see coming up?

I think it's a good thing to only support structuredAttrs for new code - this way we have less code to refactor, because every new code introduced based on this PR, will already be ready for structuredAttrs.
