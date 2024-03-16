From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name: Update .envrc to avoid using deprecated command
Date: Sat, 16 Mar 2024 04:06:22 +0000
Message-ID: <296324.rc1527066054@nixpkgs.nixlore.dev>
In-Reply-To: <296324.rc1527037687@nixpkgs.nixlore.dev>
References: <296324@nixpkgs.nixlore.dev> <296324.rc1527037687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296324#discussion_r1527066054
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/.envrc b/pkgs/test/nixpkgs-check-by-name/.envrc
> @@ -1,7 +1,7 @@
> -if has nix_direnv_watch_file; then
> -  nix_direnv_watch_file default.nix shell.nix
> -else
> +if has watch_file; then
>    watch_file default.nix shell.nix
> +else
> +  nix_direnv_watch_file default.nix shell.nix
>  fi

I checked and it is working

```
pkgs/test/nixpkgs-check-by-name on  master [!] is 📦 v0.1.0 via 🦀 v1.76.0 via ❄️  impure (nix-shell-env)
❯ echo $SOME_ENV
test
```
