From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:15:54 +0000
Message-ID: <380342.rc1947833275@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947781341@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947781341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947833275
X-GitHub-Login: MattSturgeon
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

Oh, I see...

`success -> e` evaluates to `true` when unsuccessful, while `value` is `false` when unsuccessful.

IDK if that means my suggestion doesn't work, or if it means your tests could be adapted to use the simpler impl?
