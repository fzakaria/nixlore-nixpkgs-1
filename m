From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Wed, 02 Jul 2025 06:38:43 +0000
Message-ID: <421686.rc2179241562@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2179241562
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/package.nix b/pkgs/by-name/ty/typst-full/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  );
> +  typstFull = typst.withPackages (p: builtins.attrValues p);
> +  updateTypstFull = writeShellScript "update-typst-full.sh" ''
> +    changes=()
> +    currentVersion=$(nix-instantiate --eval -E "with import ./. {}; typst-full.version or (lib.getVersion typst-full)" | tr -d '"')
> +    maintainers/scripts/update-typst-packages.py --output pkgs/by-name/ty/typst/typst-packages-from-universe.toml > /dev/null
> +    latestVersion=$(nix-instantiate --eval -E "with import ./. {}; typst-full.version or (lib.getVersion typst-full)" | tr -d '"')
> +    if [[ "$currentVersion" != "$latestVersion" ]]; then

For maintainability I would externalize this script in its own .sh file, WDYT ?
