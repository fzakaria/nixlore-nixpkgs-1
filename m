From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 22:30:32 +0000
Message-ID: <373201.rc1915697795@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912501185@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912501185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915697795
X-GitHub-Login: amozeo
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

I see why you moved here, you use it 8 lines further down.

Resolved

I cannot mark this thread as resolved actually on Github, so I'm commenting that this thread, that I created, is for me resolved
