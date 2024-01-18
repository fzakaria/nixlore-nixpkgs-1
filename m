From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 09:28:10 +0000
Message-ID: <280062.rc1457162542@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449439411@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449439411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1457162542
X-GitHub-Login: imincik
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

If this check doesn't exist, the error message is quite confusing

```
       > Running phase: installPhase
       > cp: missing destination file operand after '/nix/store/v3258iwkrrmh5iddli7sdzxgikiw3cyh-proj-data-1.16.0/'
       > Try 'cp --help' for more information.
```.

I prefer to leave it as is.
