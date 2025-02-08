From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:22:57 +0000
Message-ID: <380342.rc1947834307@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947781341@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947781341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947834307
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
> @@ -0,0 +1,120 @@
> [...]
> +  },
> +}:
> +
> +with import ../../top-level { inherit localSystem; };
> +
> +let
> +  # To silence platform specific evaluation errors
> +  discardEvaluationErrors = e: (builtins.tryEval e).success -> e;

Ah, I see.

> or if it means your tests could be adapted to use the simpler impl?

I think they would be much harder to read if we went that way, because we'd have to negate all the logic. I'll leave it as is.
