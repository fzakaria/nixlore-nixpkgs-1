From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 22:22:01 +0000
Message-ID: <373201.rc1915689275@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915689275
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -218,6 +218,27 @@ runCmd() {
>      "$@"
>  }
>  
> +getNixpkgsPath() {
> +    nixpkgsPath=
> +
> +    # Get NixOS configuration
> +    NIXOS_CONFIG=${NIXOS_CONFIG:-$(runCmd nix-instantiate --find-file nixos-config)}

nixos-rebuild fails here if `NIXOS_CONFIG` environment variable is not set and `nixos-config` nix path is not set. (This is a case for my system)
