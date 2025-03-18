From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.click-option-group: cleanup & skip failing test
Date: Tue, 18 Mar 2025 16:34:42 +0000
Message-ID: <391003.rc2001480298@nixpkgs.nixlore.dev>
In-Reply-To: <391003.rc2001411094@nixpkgs.nixlore.dev>
References: <391003@nixpkgs.nixlore.dev> <391003.rc2001411094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391003#discussion_r2001480298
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

It is discouraged to inherit it from `finalAttrs`, since that could cause issues when _overriding_ the `pname` attr.

I can't see how inheriting via `rec` would ever lead to silent errors; you would get a 404 and/or hash mismatch if the `repo` argument became invalid.

Either way, not a big deal.
