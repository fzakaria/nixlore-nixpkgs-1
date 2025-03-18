From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.click-option-group: cleanup & skip failing test
Date: Tue, 18 Mar 2025 16:06:34 +0000
Message-ID: <391003.rc2001411094@nixpkgs.nixlore.dev>
In-Reply-To: <391003.patch.5d51ccaf7d29@nixpkgs.nixlore.dev>
References: <391003@nixpkgs.nixlore.dev> <391003.patch.5d51ccaf7d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391003#discussion_r2001411094
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
> @@ -1,32 +1,40 @@
> [...]
> -  format = "setuptools";
> -  disabled = pythonOlder "3.6";
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "click-contrib";
> -    repo = pname;
> +    repo = "click-option-group";

This change seems unnecessary, since the variable happens to be the same.

Re-using `pname` via `rec` is not like using `finalAttrs.pname`, which _would_ change when overridden. Getting the binding via `rec` is effectively constant.
