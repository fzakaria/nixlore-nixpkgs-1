From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 06 May 2024 12:32:52 +0000
Message-ID: <290715.rc1590952342@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1500067917@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1500067917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590952342
X-GitHub-Login: linsui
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

https://github.com/pnpm/pnpm/issues/7115 The dev said that the format will be stable.
