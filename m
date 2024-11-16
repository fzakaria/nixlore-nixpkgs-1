From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 16 Nov 2024 23:46:00 +0000
Message-ID: <352277.rc1845260163@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845259334@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845259334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845260163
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

I agree, I didn't like it either. I was hoping a simple doCheck would work, but like you said it doesn't work with this. I'm open to ideas here. I tried passing an actual boolean to it, but it gets passed as an empty string.
