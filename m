From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Wed, 21 May 2025 12:46:34 +0000
Message-ID: <407553.rc2100202814@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2100109174@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2100109174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2100202814
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,41 @@ buildGoModule rec {
> [...]
>    nativeInstallCheckInputs = [
> -    versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
> -  versionCheckProgramArg = "--version";
> +
>    doInstallCheck = true;
> +  installCheckPhase = ''

Im not think this is good way for this app.
But i dont know how to fix this for use `versionCheckHook`
