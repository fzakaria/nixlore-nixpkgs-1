From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Wed, 15 Jan 2025 06:59:14 +0000
Message-ID: <373201.rc1916031058@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1915689275@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1915689275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1916031058
X-GitHub-Login: rnhmjoj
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

I thought `nixos-config=/etc/nixos/configuration.nix` was in the default NIX_PATH. Does `nixos-rebuild edit` not work for you?
