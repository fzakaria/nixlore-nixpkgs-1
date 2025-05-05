From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.loopy: 2024.1 -> 2025.1
Date: Mon, 05 May 2025 21:08:30 +0000
Message-ID: <404179.rc2074204955@nixpkgs.nixlore.dev>
In-Reply-To: <404179.rc2074158569@nixpkgs.nixlore.dev>
References: <404179@nixpkgs.nixlore.dev> <404179.rc2074158569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404179#discussion_r2074204955
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/constantdict/default.nix b/pkgs/development/python-modules/constantdict/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hatchling
> +  ];
> +
> +  pythonImportsCheck = [
> +    "constantdict"
> +  ];
> +
> +  # Hash value equals on each Python execution in sandbox environment

Perhaps this:
Assumes that an unpickling a pickled dict with a different python process will result in a different hash.
This doesn't seems to work in the nix sandbox, but works fine in a normal environment.

Might be a bit verbose, but I think it's for the better.
