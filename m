From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 23:23:45 +0000
Message-ID: <363629.rc1876901591@nixpkgs.nixlore.dev>
In-Reply-To: <363629.rc1876876687@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.rc1876876687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876901591
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i bash -p nix cacert curl jq common-updater-scripts
> +set -euo pipefail
> +
> +new_version="$(curl -s "https://api.github.com/repos/samuel-lucas6/Kryptor/releases?per_page=1" | jq -r '.[0].tag_name | ltrimstr("v")')"

I was thinking you'd still have the custom `update.sh` but just call `nix-update` before `fetch-deps`.

It would just save having to deal with the github API, etc.  That's assuming the default behaviour of `nix-update` is okay for this package.
