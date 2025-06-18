From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Wed, 18 Jun 2025 15:56:11 +0000
Message-ID: <370888.rc2154978145@nixpkgs.nixlore.dev>
In-Reply-To: <370888.rc2154745667@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev> <370888.rc2154745667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#discussion_r2154978145
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -382,8 +379,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ''
>        else
>          ''
> -          # replace git-svn by notification script
> -          notSupported $out/libexec/git-core/git-svn
> +          rm -f $out/libexec/git-core/git-svn

`gitMinimal` and `git` both build successfully without the `-f`, at least for x86_64-linux. I'm still building `gitSVN` and `gitFull`, but I expect those to be fine, so I'm going to make this change.
