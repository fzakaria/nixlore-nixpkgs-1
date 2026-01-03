From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sat, 03 Jan 2026 20:13:45 +0000
Message-ID: <415364.rc2659125132@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653087172@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653087172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2659125132
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    repo = "pennylane";
> +    tag = "v${version}";
> +    hash = "sha256-in57w19nWUUqVhK63ObQ3HSnphKmcmw8feqh/Aypm7c=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  doCheck = false; # Tests are very time consuming

From the documentation:
> Consider the packages A and B that depend on each other. When packaging B, a solution is to override package A not to depend on B as an input. The same should also be done when packaging A.

How? Use `pythonRemoveDeps` then drop that package from the inputs list.
