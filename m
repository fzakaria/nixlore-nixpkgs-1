From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Fri, 17 Jan 2025 10:21:28 +0000
Message-ID: <373201.rc1919883717@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1915689275@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1915689275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1919883717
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

It didn't make sense to use this environment variable or nix path when I introduced buidling system by attrset in pr 320462, when I was inspired by nix-build arguments.

> Does `nixos-rebuild edit` not work for you?

yes, both `nixos-rebuild edit` and `nixos-rebuild edit --file /path/to/nixos/config/entry-point.nix` does not work.
