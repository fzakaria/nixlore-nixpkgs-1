From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbenv: 1.2.0 -> 1.3.0 and migrate to pkgs/by-name and format using nixfmt
Date: Wed, 06 Nov 2024 11:55:00 +0000
Message-ID: <353850.rc1830893036@nixpkgs.nixlore.dev>
In-Reply-To: <353850.rc1830157995@nixpkgs.nixlore.dev>
References: <353850@nixpkgs.nixlore.dev> <353850.rc1830157995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353850#discussion_r1830893036
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
> @@ -24,19 +29,20 @@ stdenv.mkDerivation rec {
>      mv libexec $out
>      ln -s $out/libexec/rbenv $out/bin/rbenv
>  
> -    installShellCompletion completions/rbenv.{bash,zsh}
> +    installShellCompletion --zsh completions/_rbenv
> +    installShellCompletion --bash completions/rbenv.bash

This change is about 2 things, @fzakaria:
* Upstream renamed `completions/rbenv.zsh` to `completions/_rbenv`
* I felt adding the `--zsh` and `--bash` option would convey more explicitly which type of shell completion is installed.
