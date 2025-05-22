From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 17:58:58 +0000
Message-ID: <409823.rc2103120997@nixpkgs.nixlore.dev>
In-Reply-To: <409823.rc2103118830@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev> <409823.rc2103118830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#discussion_r2103120997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -22,19 +22,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> +  doInstallCheck = true;
>    nativeInstallCheckInputs = [
>      versionCheckHook
>    ];
>    versionCheckProgramArg = "--version";
> -  doInstallCheck = true;

yes, I usually move `doInstallCheck` so it is the first attribute. If this is an issue, I can move it back.
