From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 02:58:31 +0000
Message-ID: <269356.rc1411545289@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.77d3093caa67@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.77d3093caa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1411545289
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17882,19 +17885,19 @@ with pkgs;
> [...]
> -  pypy3Packages = pypy3.pkgs;
> -  pypy39Packages = pypy39.pkgs;
> -  pypy310Packages = pypy310.pkgs;
> +  python27Packages = python27.pkgs // { __attrsFailEvaluation = true; };
> +  python38Packages = python38.pkgs // { __attrsFailEvaluation = true; };
> +  python39Packages = python39.pkgs // { __attrsFailEvaluation = true; };
> +  python310Packages = builtins.removeAttrs (recurseIntoAttrs python310.pkgs) [ "pythonPackages" ];
> +  python311Packages = builtins.removeAttrs (recurseIntoAttrs python311.pkgs) [ "pythonPackages" ];

These still look like backwards incompatibilities, there's a couple others like this. (same as https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406958278)
