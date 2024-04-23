From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 23 Apr 2024 00:14:56 +0000
Message-ID: <274052.rc1575489788@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2016000207@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2016000207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1575489788
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/test-build.sh b/pkgs/by-name/dr/draupnir/test-build.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix coreutils
> +
> +if [ ! -z "$CLEAN" ]; then
> +  nix-env -e draupnir
> +  nix-store --gc
> +  nix-collect-garbage -d

I don't like the way this script works. It mutates global state in funny ways which I think are not required? I think you can just use `nix-shell -I nixpkgs=./. -p draupnir` or so?

Either way I don't think it should be included.
