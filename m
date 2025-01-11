From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:42:39 +0000
Message-ID: <303849.rc1912015713@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911969394@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911969394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1912015713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
> @@ -0,0 +1,104 @@
> [...]
> +  },
> +}:
> +
> +with import ../../top-level { inherit localSystem; };
> +
> +let
> +  # To silence platform specific evaluation errors
> +  discardEvaluationErrors = e: (builtins.tryEval e).success -> e;

I went through the code again and I think `discardEvaluationErrors` does not necessarily make the test less effective. In fact it makes it more **specific**. The calls to this function are placed only around conditionals, so the evaluation errors can only come from evaluating those package sets.

These tests are not meant to test the evaluation of each package set, but to test the composability of them, i.e. they are supposed to test the code in `stage.nix`, not further downstream. If `stdenv` for a certain package set is broken, this is not the place to test it, imho.
