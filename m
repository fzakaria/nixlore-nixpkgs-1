From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Wed, 19 Aug 2026 22:57:40 +0000
Message-ID: <379637.rc3817352986@nixpkgs.nixlore.dev>
In-Reply-To: <379637.rc2608807433@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.rc2608807433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r3817352986
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -434,7 +436,17 @@ let
>      // optionalAttrs (attrs ? checkPhase) {
>        # If given use the specified checkPhase, otherwise use the setup hook.
>        # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
> -      installCheckPhase = attrs.checkPhase;
> +      installCheckPhase =
> +        lib.replaceStrings
> +          [ "runHook preCheck\n" "runHook postCheck\n" ]
> +          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]

I'm a little worried there may be a fundamental flaw in this approach: what if someone has explicitly added hooks to `pre`/`postCheck` elsewhere, and expect _those_ to run.

We can't practically amend all hooks in `nativeBuildInputs`(etc) and the drv-buildscript to replace usage of `preCheck`, so perhaps we instead need to merge `preCheck` and `preInstallCheck` during the actual build? If we make it so that the actual build-time arrays are effectively the same, then it doesn't matter (too much) which one people reference in their hooks & scripts.

```bash
# Concat preCheck hooks into one array
concatTo preInstallCheck preCheck

# Alias preCheck->preInstallCheck
preCheck=preInstallCheck
```

One downside of that approach is that we loose discrimination between `preCheck` and `preInstallCheck` in non-python-specific hooks that are intentionally targeting one or the other. So we may end up running some hooks that are not intended to run with the installCheckPhase...
