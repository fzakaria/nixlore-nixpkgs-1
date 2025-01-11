From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 12:13:11 +0000
Message-ID: <303849.rc1911986331@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1911969394@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1911969394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1911986331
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

Without those, I have errors like this quickly:

```
error: x86_64 Darwin package set can only be used on Darwin systems.
```

Those are the errors thrown in `pkgs/top-level/stage.nix`. Any idea how I could target those more specifically - without replicating the logic around those into the tests?
