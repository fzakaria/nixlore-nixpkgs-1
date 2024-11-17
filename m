From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 06:35:35 +0000
Message-ID: <352277.rc1845304210@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845259334@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845259334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845304210
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,136 @@
> [...]
> +    echo "Executing neovimRequireCheckHook"
> 
> +    # TODO: better way to skip checking?
> +    # Can we use a doCheck=false or some other way ?
> +    if [ "${nvimRequireCheck[*]}" = "false" ]; then
> +        echo "nvimRequireCheck set to false...Skipping neovim require check"
> +        return
> +    fi

I ended up moving those checkHooks to the nativeCheckHooks so we can just do a doCheck = false.
