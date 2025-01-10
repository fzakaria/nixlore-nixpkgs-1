From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 11:44:20 +0000
Message-ID: <287852.rc1910262727@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1908410090@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1908410090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910262727
X-GitHub-Login: spacefrogg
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

The build failures only affect people that use `mkFactorApplication`, correct? Then I would say this is an ideal situation to go forward with this now and force everybody to write future proof build scripts.
