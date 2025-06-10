From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Tue, 10 Jun 2025 17:05:55 +0000
Message-ID: <413785.rc2138388837@nixpkgs.nixlore.dev>
In-Reply-To: <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2138388837
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -73,115 +33,46 @@ let
> [...]
> +  pname = "cursor";
>  
> -  installPhase = ''
> -    runHook preInstall
> -    mkdir -p $out/
> +  # You can find the current VSCode version in the About dialog:
> +  # workbench.action.showAboutDialog (Help: About)
> +  vscodeVersion = "1.96.2";

You should inherit the version from `vscode` instead.
