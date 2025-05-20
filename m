From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 19:00:39 +0000
Message-ID: <407775.rc2098671128@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098439087@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098439087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098671128
X-GitHub-Login: PerchunPak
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

Oh, probably that is why `applyPatches` was used originally

Anyway, I would resolve this conversation, but I don't have a button (thanks github)
