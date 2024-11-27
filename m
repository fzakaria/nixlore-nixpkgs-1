From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 14:26:57 +0000
Message-ID: <352277.rc1860763784@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1860763784
X-GitHub-Login: PerchunPak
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

You forgot to push require-no-failures here?
