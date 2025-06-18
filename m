From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Wed, 18 Jun 2025 14:42:08 +0000
Message-ID: <370888.rc2154797034@nixpkgs.nixlore.dev>
In-Reply-To: <370888.rc2154745667@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev> <370888.rc2154745667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#discussion_r2154797034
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

Good question. I used `rm -f` here since it's replacing `unlink <file> || true`, and my goal wasn't to change the fundamental build behaviour, but I'll check now to see if removing the `-f` is viable…
