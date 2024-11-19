From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Tue, 19 Nov 2024 21:48:28 +0000
Message-ID: <352277.rc1849098897@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1849098897
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,143 @@
> [...]
> +            plugin+=("${BASH_REMATCH[1]}")
> +        elif [[ "$lua_file" =~ lua/([^/]+).lua$ ]]; then
> +            echo "$lua_file"
> +            lua_name+=("${BASH_REMATCH[1]}")
> +        elif [[ "$lua_file" =~ lua/(.*)\.lua$ ]]; then
> +            echo "$lua_file"
> +            lua_subfolder+=("${BASH_REMATCH[1]//\//.}")
> +        elif [[ "$lua_file" =~ .*source/(.*)\.lua$ ]]; then

```suggestion
        elif [[ "$lua_file" =~ .*source/(.*)\.lua$ && ! "$lua_file" =~ (scripts?|tests?|spec) ]]; then
```

Thinking it might be good to just blacklist common locations for infrastructure files that a user won't be loading... this would keep us from having to disable the checkPhase on a few of the vim plugins that just have test/debug stuff.
