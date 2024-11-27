From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 14:29:06 +0000
Message-ID: <352277.rc1860767369@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1860763784@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1860763784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1860767369
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,136 @@
> [...]
> +        echo -e "\n${RED}Require check failed for the following modules:${NC}"
> +        for module in "${failed_modules[@]}"; do
> +            echo -e "  ${RED}- $module${NC}"
> +        done
> +    fi
> +    echo "======================================================"
> +
> +    if [ "${#successful_modules[@]}" -eq 0 ]; then

I haven't pushed the change until the https://github.com/NixOS/nixpkgs/pull/359307 stuff are all in master. Wanted to wait until we don't have a bunch of broken packages
