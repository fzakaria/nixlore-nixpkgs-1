From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Tue, 10 Dec 2024 13:23:52 +0000
Message-ID: <363629.rc1878088577@nixpkgs.nixlore.dev>
In-Reply-To: <363629.rc1876970770@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.rc1876970770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1878088577
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i bash -p bash nix nix-update git cacert
> +set -euo pipefail
> +
> +nix-update kryptor

> what do you think about something like nugetDeps = dotnet_sdk.fetchNugetDeps { hash = "..."; ... };?

The problem is that restore isn't deterministic.  There's no lock-file in most packages, and even if there was, the dotnet lockfile mechanism has some problems.

It's a good idea though.  Maybe we'll get there eventually.
