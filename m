From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 09:32:20 +0000
Message-ID: <280062.rc1457168204@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449440294@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449440294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1457168204
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/package.nix b/pkgs/by-name/pr/proj-data/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    for grid in ${builtins.toString gridPackages}; do
> +      if [ ! -d $grid ]; then
> +        echo "ERROR: Grid ($grid) does not exist."
> +        exit 1
> +      fi
> +
> +      cp $grid/!(*.sh|*.py) $out/

Good point, but it is very hard to create future-proof list of allowed file types. I would prefer to leave it as is for now.
