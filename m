From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:16:49 +0000
Message-ID: <296697.rc1617577911@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617577911
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +      # https://gist.github.com/MikaelFangel/2c36f7fd07ca50fac5a3255fa1992d1a
> +
> +      makeWrapper ${nodePackages.pnpm}/bin/pnpm $out/bin/sharkey \
> +        --run $out/data
> +        --prefix LD_LIBRARY_PATH : ${libPath} \
> +        --prefix NODE_ENV : production
> +        --add-flags migrateandstart

Should this really be always passed? Wouldn't it make more sense to *not* be passing it and let the consumer choose which script to invoke? e.g. a consumer might want to run just `sharkey migrate` when doing internal maintenance, or just `sharkey start` to start without a db migration. there also exists `sharkey init` which is mostly useless because `sharkey migrate` will initialize an empty DB, and there's also `sharkey revert` which undoes a migration, and that one is *not* covered by `migrateandstart`.

`migrateandstart` is a good choice for the "default command", though, so we should absolutely be using that for the systemd service.
