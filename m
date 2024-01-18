From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 21:38:59 +0000
Message-ID: <280062.rc1458004097@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449439411@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449439411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1458004097
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/package.nix b/pkgs/by-name/pr/proj-data/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook preInstall
> +    shopt -s extglob
> +
> +    mkdir -p $out
> +    cp README.DATA $out/README-PROJ-DATA.md
> +
> +    for grid in ${builtins.toString gridPackages}; do
> +      if [ ! -d $grid ]; then

Sounds good. In that case I'd recommend changing the check to `if ! [[ -d "$grid" ]]` - it won't produce a syntax error if anyone includes an empty grid package by accident.
