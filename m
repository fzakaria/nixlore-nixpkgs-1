From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle-completion: modernize, add update script
Date: Thu, 07 Nov 2024 18:11:28 +0000
Message-ID: <354145.rc1833151427@nixpkgs.nixlore.dev>
In-Reply-To: <354145.rc1832611766@nixpkgs.nixlore.dev>
References: <354145@nixpkgs.nixlore.dev> <354145.rc1832611766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354145#discussion_r1833151427
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-completion/package.nix b/pkgs/by-name/gr/gradle-completion/package.nix
> @@ -1,37 +1,51 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out
> -    install -Dm0644 ./_gradle $out/share/zsh/site-functions/_gradle
> -    install -Dm0644 ./gradle-completion.bash $out/share/bash-completion/completions/gradle
> +    installShellCompletion --bash --name gradle gradle-completion.bash
> +    installShellCompletion --zsh _gradle

Good catch, I forgot that the script is pretty smart 🙂

I didn't use this verbatim, but I did something very similar:

https://github.com/NixOS/nixpkgs/blob/c4c5c9049ef5a7e6cd1b0f2df674e76001f757c8/pkgs/by-name/gr/gradle-completion/package.nix#L34-L40
