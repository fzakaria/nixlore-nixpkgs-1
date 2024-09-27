From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix cross-compilation eval failures
Date: Fri, 27 Sep 2024 06:43:32 +0000
Message-ID: <344499.rc1778087854@nixpkgs.nixlore.dev>
In-Reply-To: <344499.patch.976e5387d2c2@nixpkgs.nixlore.dev>
References: <344499@nixpkgs.nixlore.dev> <344499.patch.976e5387d2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344499#discussion_r1778087854
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -166,7 +166,9 @@ let
>  
>      nativeBuildInputs = [
>        copyDesktopItems
> -      (wrapGAppsHook3.override { makeWrapper = makeShellWrapper; })
> +      # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
> +      # Has to inherit from `buildPackages` even though `makeWrapper` is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
> +      (buildPackages.wrapGAppsHook3.override { inherit (buildPackages) makeWrapper; })

What about makeShellWrapper? Or is the change intentional?
