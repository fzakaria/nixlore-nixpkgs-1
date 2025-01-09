From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 09 Jan 2025 09:18:18 +0000
Message-ID: <287852.rc1908410090@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1908410090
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

Does that mean we support only `__structuredAttrs = true` here?

We are on the way to making setup hooks in Nixpkgs support `__structuredAttrs = true;` (#205690). That's a long journey, and some workflows still don't come with such support. Using these setup hooks (or packages that provide such setup hooks) as part of `mkFactorApplication`'s `nativeBuildInputsl` will result in build failure or surprising behavior if only `__structuredAttrs = true` is supported.

Cc: @wolfgangwalther
