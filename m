From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zstd: init at 0-unstable-2020-06-03
Date: Sat, 21 Sep 2024 23:39:52 +0000
Message-ID: <343489.rc1769673172@nixpkgs.nixlore.dev>
In-Reply-To: <343489@nixpkgs.nixlore.dev>
References: <343489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343489#discussion_r1769673172
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  melpaBuild,
> +  pkgs,

It is better to list `stdenv` and `zstd` directly because it is more clear and I guess it is better for cross compilation.

To avoid infinite recursion, do something like this: https://github.com/NixOS/nixpkgs/blob/2a3a53a2fe8ae563c3c3c4d39c189ebc31acc308/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix#L28.
