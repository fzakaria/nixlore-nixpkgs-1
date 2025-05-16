From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Fri, 16 May 2025 18:31:30 +0000
Message-ID: <407553.rc2093512780@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2093262524@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2093262524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2093512780
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,29 @@ buildGoModule rec {
> [...]
>  
> -  nativeInstallCheckInputs = [
> -    versionCheckHook
> -  ];
> -  versionCheckProgramArg = "--version";
> -  doInstallCheck = true;
> +  # Skip version check which tries to run the program (causing HOME issues)
> +  doInstallCheck = false;

Thanks, I'll look into that.
I've already tried a similar approach, but it caused me problems.
