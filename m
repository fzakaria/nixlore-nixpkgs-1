From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 13 Jan 2025 07:29:46 +0000
Message-ID: <373201.rc1912765476@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912501185@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912501185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912765476
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -553,16 +549,37 @@ prebuiltNix() {
> [...]
> +getNixpkgsPath() {
> +    nixpkgsPath=
> +
> +    # Get NixOS configuration
> +    NIXOS_CONFIG=${NIXOS_CONFIG:-$(runCmd nix-instantiate --find-file nixos-config)}
> +    if [[ -d $NIXOS_CONFIG ]]; then
> +        NIXOS_CONFIG=$NIXOS_CONFIG/default.nix
> +    fi

I think it makes sense now that `getNixpkgsPath` is at the top (what I had intended to do).
