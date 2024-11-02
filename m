From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 22:00:32 +0000
Message-ID: <353142.rc1826861204@nixpkgs.nixlore.dev>
In-Reply-To: <353142.rc1826856815@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev> <353142.rc1826856815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#discussion_r1826861204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -413,7 +413,7 @@ else let
>        enableParallelChecking = attrs.enableParallelChecking or true;
>        enableParallelInstalling = attrs.enableParallelInstalling or true;
>      } // optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
> -      NIX_HARDENING_ENABLE = enabledHardeningOptions;

> Aren't non-env things also exposed as bash variables in the builder, just not into the environment?

Kind of an "aha" moment for me. But yeah `env` = "environment variables". I had quite a misconception here. Not sure what actually.
