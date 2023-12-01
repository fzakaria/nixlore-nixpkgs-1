From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `mkPackageOptionMD` with `mkPackageOption`
Date: Fri, 01 Dec 2023 00:43:55 +0000
Message-ID: <271247.rc1411468051@nixpkgs.nixlore.dev>
In-Reply-To: <271247.rc1411448421@nixpkgs.nixlore.dev>
References: <271247@nixpkgs.nixlore.dev> <271247.rc1411448421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271247#discussion_r1411468051
X-GitHub-Login: h7x4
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

That makes sense. I've removed the commit and added a new commit with a deprecation notice in the release notes.
