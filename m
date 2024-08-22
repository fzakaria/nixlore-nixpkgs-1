From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: use git and man in installCheckInputs
Date: Thu, 22 Aug 2024 04:49:19 +0000
Message-ID: <336265.rc1726334870@nixpkgs.nixlore.dev>
In-Reply-To: <336265.rc1724669256@nixpkgs.nixlore.dev>
References: <336265@nixpkgs.nixlore.dev> <336265.rc1724669256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336265#discussion_r1726334870
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -87,6 +87,13 @@ in
>  , pkgsi686Linux
>  , runCommand
>  }: let
> +
> +  # perl (dependency of git/man) doesn't build on pkgsStatic, but since it's just used for tests, we can ignore it
> +installCheckInputs = lib.optional atLeast221

I think the comment is somewhat misleading now that the explicit workaround is gone.
