From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Wed, 18 Jun 2025 14:22:44 +0000
Message-ID: <370888.rc2154745667@nixpkgs.nixlore.dev>
In-Reply-To: <370888.patch.ec85d0a7c952@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev> <370888.patch.ec85d0a7c952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#discussion_r2154745667
X-GitHub-Login: SuperSandro2000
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

small note: would we not want to use -f here to know when it fails because the file moved or something else changed?
