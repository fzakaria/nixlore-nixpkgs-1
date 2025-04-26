From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:35:14 +0000
Message-ID: <390952.rc2061537628@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061537628
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -127,10 +127,11 @@ let
> [...]
>        # extendModules.
> -      internalModule = rec {
> +      # Cannot use 'config' here. This causes infinite recursion.
> +      internalModule = {
>          _file = "lib/modules.nix";
>  
> -        key = _file;
> +        key = "lib/modules.nix";

These two lines should be in a separate commit.
