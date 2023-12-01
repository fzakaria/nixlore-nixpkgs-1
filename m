From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `mkPackageOptionMD` with `mkPackageOption`
Date: Fri, 01 Dec 2023 00:17:11 +0000
Message-ID: <271247.rc1411448421@nixpkgs.nixlore.dev>
In-Reply-To: <271247.r1758757689@nixpkgs.nixlore.dev>
References: <271247@nixpkgs.nixlore.dev> <271247.r1758757689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271247#discussion_r1411448421
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -223,7 +223,7 @@ rec {
>    /* Alias of mkPackageOption. Previously used to create options with markdown
>       documentation, which is no longer required.
>    */
> -  mkPackageOptionMD = mkPackageOption;
> +  mkPackageOptionMD = lib.warn "mkPackageOptionMD is a deprecated alias of mkPackageOption." mkPackageOption;

in 24.05 we should not add a warning, only a deprecation notice to the release notes. 24.11 (or better yet, 25.05) can add the warning. adding it now already would cause the same pains home-manager is now seeing for other reasons: outside modules that target both supported releases and unstable would receive fundamentally unfixable warnings.
