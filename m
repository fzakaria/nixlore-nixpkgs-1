From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:59:20 +0000
Message-ID: <303849.rc1912034102@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911969234@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911969234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1912034102
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  # To silence platform specific evaluation errors
> +  discardEvaluationErrors = e: (builtins.tryEval e).success -> e;
> +
> +  # Basic test for idempotency of the package set, i.e:
> +  # Applying the same package set twice should work and
> +  # not change anything.
> +  isIdempotent = set: discardEvaluationErrors (pkgs.${set}.stdenv == pkgs.${set}.${set}.stdenv);

This seems to support the idea that those platforms should affect stdenv's outpath:

https://github.com/NixOS/nixpkgs/blob/48d5c5fec28f21dd4c49c47d4cf90790d5cee6df/pkgs/stdenv/generic/default.nix#L167
