From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Fri, 17 Jan 2025 13:12:31 +0000
Message-ID: <373201.rc1920171905@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1915689275@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1915689275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1920171905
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

if $NIXOS_CONFIG is empty and getting nix-config from nix-path fails, don't execute code where $NIXOS_CONFIG is used.
