From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:02:19 +0000
Message-ID: <303849.rc1911985032@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911968685@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911968685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1911985032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
> @@ -0,0 +1,104 @@
> [...]
> +    && discardEvaluationErrors (pkgs.pkgsLinux.${set}.stdenv.buildPlatform.isLinux)
> +    && discardEvaluationErrors (pkgs.pkgsMusl.${set}.stdenv.hostPlatform.isMusl)
> +    && discardEvaluationErrors (pkgs.pkgsStatic.${set}.stdenv.hostPlatform.isStatic)
> +    && discardEvaluationErrors (pkgs.pkgsi686Linux.${set}.stdenv.hostPlatform.isx86_32)
> +    && discardEvaluationErrors (pkgs.pkgsx86_64Darwin.${set}.stdenv.hostPlatform.isx86_64);
> +in
> +
> +# Appends same flags over and over again

I'm referring to the `defaultHardeningFlags` which this package set adds. Consider:

```
% nix-instantiate --eval -A pkgs.pkgsExtraHardening.stdenv.cc.defaultHardeningFlags
[ "bindnow" "format" "fortify" "fortify3" "pic" "relro" "stackprotector" "strictoverflow" "zerocallusedregs" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" ]
```

and

```
nix-instantiate --eval -A pkgs.pkgsExtraHardening.pkgsExtraHardening.pkgsExtraHardening.stdenv.cc.defaultHardeningFlags
[ "bindnow" "format" "fortify" "fortify3" "pic" "relro" "stackprotector" "strictoverflow" "zerocallusedregs" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" "shadowstack" "pacret" "stackclashprotection" "trivialautovarinit" ]
```

A lot more flags, repeated.

There's something odd going on, too: One layer of pkgsExtraHardening adds two instances of each of those flags...

Anyway, this happens before this PR already, we just can't test idempotency here.
