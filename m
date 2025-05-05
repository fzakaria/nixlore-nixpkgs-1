From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.loopy: 2024.1 -> 2025.1
Date: Mon, 05 May 2025 21:09:34 +0000
Message-ID: <404179.rc2074206301@nixpkgs.nixlore.dev>
In-Reply-To: <404179.rc2074158569@nixpkgs.nixlore.dev>
References: <404179@nixpkgs.nixlore.dev> <404179.rc2074158569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404179#discussion_r2074206301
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

> Sorry for miss leading. I must be misremembering something. I test it again via nix develop out of sandbox, the pytest still raise AssertionError in test_pickle_hash.

It seemed to work fine for me, though I used 
`nix-shell -I nixpkgs=./. -p "python313.withPackages (ps: [ ps.constantdict ps.pytest ])"`
for setting up my environment
