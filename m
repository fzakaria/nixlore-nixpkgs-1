From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Thu, 26 Dec 2024 06:16:01 +0000
Message-ID: <368183.rc1897666047@nixpkgs.nixlore.dev>
In-Reply-To: <368183.rc1897501763@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.rc1897501763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897666047
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -72,7 +80,9 @@ stdenv.mkDerivation rec {
>      git
>      zsh
>    ];
> -  doInstallCheck = true;
> +  # On darwin:
> +  # "zsh compinit: insecure directories, run compaudit for list."
> +  doInstallCheck = stdenv.hostPlatform.isLinux;

> maybe the something specific in your `/etc/zshrc` or similar is causing issues? maybe something like this to disable global rcs if you're not running in the sandbox(?).
> zsh -d
> 
> ```diff
> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> index 04afd67b7c21..d0eab16e0dec 100644
> --- a/pkgs/by-name/gi/gitstatus/package.nix
> +++ b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
>      # run zsh as a full-fledged independent process and then wait for it to
>      # exit. (The "exit" statements in the zshrc ensure that zsh will exit
>      # almost immediately after starting.)
> -    ZDOTDIR=. zsh -i &
> +    ZDOTDIR=. zsh -d -i &
>      wait $!
>    '';
>  
> ```
> 

this works, thanks!

> and thanks for taking up this PR -- I don't use this package but have seen enough of these vendored zlib issues from working on the llvm-19 update.

Sure, thanks for your patch!
