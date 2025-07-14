From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 15:20:10 +0000
Message-ID: <424639.rc2205201101@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205201101
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

If it a package has a `passthru.updateScript` (like n8n):

https://github.com/NixOS/nixpkgs/blob/58f864ff46ae07fbf79cb7e83526c678157c343e/pkgs/by-name/n8/n8n/package.nix#L98

then you can update the package with `nix-shell maintainers/scripts/update.nix --argstr package n8n` (you can also add `--argstr commit true --argstr skip-prompt true` for more convenience)

However if a package doesn't have `passthru.updateScript`, you can set the hash to an empty string, build the package, then copy the new hash from the error message
