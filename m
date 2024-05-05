From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 11:06:21 +0000
Message-ID: <290715.rc1590280004@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1500067917@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1500067917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590280004
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +      # https://github.com/NixOS/nixpkgs/blob/763e59ffedb5c25774387bf99bc725df5df82d10/pkgs/applications/misc/pot/default.nix#L56
> +      installPhase = ''
> +        runHook preInstall
> +
> +        export HOME=$(mktemp -d)
> +        pnpm config set store-dir $out
> +        pnpm install --frozen-lockfile --ignore-script

I have now pinned the pnpm version used by this function. This will almost certainly guarantee reasonable1 reproducibility.

1: Perhaps different Node.js versions could influence the reproducibility, but I would argue that it's reasonably reproducible nevertheless.
