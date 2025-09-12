From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Fri, 12 Sep 2025 07:49:58 +0000
Message-ID: <407091.rc2343319717@nixpkgs.nixlore.dev>
In-Reply-To: <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2343319717
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
> @@ -0,0 +1,121 @@
> +#!/usr/bin/env bash

With very little adjustments, this could be POSIX-compliant & switch to `/bin/sh` for portability. I *think* only `pushd` & `popd` need to change… something like `cd "xxx"; cd - >/dev/null`.
