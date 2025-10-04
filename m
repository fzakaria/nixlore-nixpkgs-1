From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Sat, 04 Oct 2025 11:54:37 +0000
Message-ID: <407091.rc2403934757@nixpkgs.nixlore.dev>
In-Reply-To: <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2403934757
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
> @@ -0,0 +1,132 @@
> +#!/usr/bin/env sh

Double-check me, but I am pretty sure there is a reason this needs to use `#!/bin/sh` to prefer the system’s default POSIX shell (no Bash or env requirement; works on Linux, BSD, Haiku & so on). Even NixOS & the Nix sandbox has has `/bin/sh`.
