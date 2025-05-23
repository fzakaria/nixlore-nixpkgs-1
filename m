From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xh: modernize, adopt
Date: Fri, 23 May 2025 00:54:06 +0000
Message-ID: <409911.rc2103617610@nixpkgs.nixlore.dev>
In-Reply-To: <409911.patch.73f10046fc13@nixpkgs.nixlore.dev>
References: <409911@nixpkgs.nixlore.dev> <409911.patch.73f10046fc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409911#discussion_r2103617610
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
> @@ -59,15 +61,21 @@ rustPlatform.buildRustPackage rec {
>      $out/bin/xhs --help > /dev/null
>    '';
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };

I've confirmed that the latest versions do not use non-stable release tags. :+1: 

https://github.com/ducaale/xh/tags
