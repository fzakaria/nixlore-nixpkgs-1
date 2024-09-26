From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Thu, 26 Sep 2024 01:24:53 +0000
Message-ID: <344015.rc1776172445@nixpkgs.nixlore.dev>
In-Reply-To: <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev> <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#discussion_r1776172445
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    mv ${appName} $out/Applications
> +    cp -R bin $out
> +    mkdir -p $out/share
> +    cp -R shell-completion $out/share

```suggestion
    installShellCompletion --bash shell-completion/bash/aerospace
    installShellCompletion --fish shell-completion/fish/aerospace.fish
    installShellCompletion --zsh shell-completion/zsh/_aerospace
```
