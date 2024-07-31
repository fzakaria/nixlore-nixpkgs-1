From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 31 Jul 2024 01:24:07 +0000
Message-ID: <287852.rc1697776743@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697776743
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +    export XDG_CACHE_HOME="$TMPDIR/.cache"
> +
> +    ${factor-lang}/bin/factor ${deployScript} "./${vocabName}" "$out/lib/factor"
> +    cp "$TMPDIR/factor-temp"/*.image "$out/lib/factor/$vocabBaseName"
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

```suggestion
  installPhase = attrs.installPhase or ''
```
