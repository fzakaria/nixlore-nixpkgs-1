From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 11 Dec 2025 01:28:51 +0000
Message-ID: <379637.rc2608807433@nixpkgs.nixlore.dev>
In-Reply-To: <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev> <379637.patch.38b3cde77725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#discussion_r2608807433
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

This doesn't feel particularly robust, but it should cover 99% of cases.
