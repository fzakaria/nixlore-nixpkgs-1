From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 17:07:31 +0000
Message-ID: <407775.rc2098478611@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098439087@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098439087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098478611
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -60,9 +57,13 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    sourceRoot = "${src.name}/app/${app-type}";
> +    inherit
> +      pname
> +      version
> +      src
> +      patches
> +      ;
> +    postPatch = "cd ${pnpmRoot}";

The patches apply after cd-ing into sourceRoot, but the patch is made with the default sourceRoot in mind.
Somehow we have to get the patches to apply in both, correctly.

IIRC there is also some possible patchFlags we can pass (maybe -p1 or -p2) which strips the prefixes of patches, that could be used too, instead.
