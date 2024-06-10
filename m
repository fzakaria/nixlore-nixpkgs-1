From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 11:30:55 +0000
Message-ID: <318015.rc1633093500@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632439271@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632439271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1633093500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-language-server/package.nix b/pkgs/by-name/vi/vim-language-server/package.nix
> @@ -25,20 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      yarnConfigHook
> +    yarnBuildHook
>      # Needed for executing package.json scripts

> Nope 😅 lets see how other packages are done and if it becomes a general pattern, we can still add it.

BTW `patchShebangs` won't patch the shebangs without the a `node` in `$PATH`. I do plan to iterate all the rest of the 36 packages that use `mkYarnPackage`, so I'll keep this thread open and keep in mind to rethink about it after I finish iterating.
