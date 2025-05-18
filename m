From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: fix x86_64-darwin
Date: Sun, 18 May 2025 08:43:58 +0000
Message-ID: <407935.rc2094436673@nixpkgs.nixlore.dev>
In-Reply-To: <407935.patch.7924c28ad9b7@nixpkgs.nixlore.dev>
References: <407935@nixpkgs.nixlore.dev> <407935.patch.7924c28ad9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407935#discussion_r2094436673
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -118,6 +119,23 @@ let
>  
>      sourceRoot = "${src.name}/core";
>  
> +    # x86_64-darwin fails with:
> +    # "link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego"
> +    # This is fixed in purego 0.8.3, but wandb-core uses 0.8.2, so we pull in the fix here.
> +    patches = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +      (fetchpatch {

fetchpatch2 is now preferred 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
