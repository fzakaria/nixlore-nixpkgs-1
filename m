From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Wed, 21 May 2025 18:57:06 +0000
Message-ID: <407553.rc2100964361@nixpkgs.nixlore.dev>
In-Reply-To: <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2100964361
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -34,28 +35,48 @@ buildGoModule rec {
> [...]
>    nativeInstallCheckInputs = [
> -    versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
> -  versionCheckProgramArg = "--version";
> +
>    doInstallCheck = true;
> +  installCheckPhase = ''

The phase hooks are missing here too.
