From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Sat, 12 Oct 2024 00:56:16 +0000
Message-ID: <333788.rc1797513226@nixpkgs.nixlore.dev>
In-Reply-To: <333788.patch.1908ad1385b4@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev> <333788.patch.1908ad1385b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788#discussion_r1797513226
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -368,11 +368,44 @@ fi
> [...]
> +    # From NIX_PATH
> +    if ! buildFile=$(runCmd nix-instantiate --find-file nixos-system 2>/dev/null); then
> +        # From system.nix up from the current directory
> +        if ! buildFile=$(findInParents "$PWD" system.nix); then
> +            # Hardcoded to /etc/nixos/system.nix
> +            if [[ -f "/etc/nixos/system.nix" ]]; then
> +                buildFile=/etc/nixos/system.nix
> +            fi

I don't think this path should be hardcoded in nixos-rebuild. Setup with channels doesn't have /etc/nixos/configuration.nix hardcoded and uses nixos-config in `NIX_PATH` instead to find its configuration there. If the /etc/nixos/system.nix must be hardcoded, it should be in NixOS modules instead, similar to channel setup.
