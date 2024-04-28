From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spylls: init at 0.1.5
Date: Sun, 28 Apr 2024 09:48:27 +0000
Message-ID: <295371.rc1582074150@nixpkgs.nixlore.dev>
In-Reply-To: <295371.rc1542166538@nixpkgs.nixlore.dev>
References: <295371@nixpkgs.nixlore.dev> <295371.rc1542166538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295371#discussion_r1582074150
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spylls/default.nix b/pkgs/development/python-modules/spylls/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pytest # hack for fix error: `pytest not installed`
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "pytest"
> +  ];
> +

> if a package needs another package in version 0.2.0, but the latest version of the package is 0.2.5, do I need to commit version 0.2.0 and then 0.2.5?

No. `pythonRelaxDepsHook` simply ignores upstream version constraints.
It does not reference previous versions.
