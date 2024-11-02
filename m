From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 21:45:27 +0000
Message-ID: <353142.rc1826856815@nixpkgs.nixlore.dev>
In-Reply-To: <353142.patch.aaeeef5b6c78@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev> <353142.patch.aaeeef5b6c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#discussion_r1826856815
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

I'm confused why this seems to work without `env.`. Does it?

I would have expected structuredAttrs to require passing it via `env`.
