From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle-completion: modernize, add update script
Date: Thu, 07 Nov 2024 12:37:24 +0000
Message-ID: <354145.rc1832611766@nixpkgs.nixlore.dev>
In-Reply-To: <354145.patch.a49f4cf7f51b@nixpkgs.nixlore.dev>
References: <354145@nixpkgs.nixlore.dev> <354145.patch.a49f4cf7f51b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354145#discussion_r1832611766
X-GitHub-Login: SuperSandro2000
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

```suggestion
    installShellCompletion --cnd gradle \
      --bash gradle-completion.bash \
      --zsh _gradle
```
