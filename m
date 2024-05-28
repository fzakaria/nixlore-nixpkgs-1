From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:10:03 +0000
Message-ID: <296697.rc1617569632@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617569632
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +      cp -r locales node_modules built fluent-emojis tossface-emojis sharkey-assets packages package.json pnpm-workspace.yaml $out/data
> +
> +      # https://gist.github.com/MikaelFangel/2c36f7fd07ca50fac5a3255fa1992d1a
> +
> +      makeWrapper ${nodePackages.pnpm}/bin/pnpm $out/bin/sharkey \
> +        --run $out/data
> +        --prefix LD_LIBRARY_PATH : ${libPath} \
> +        --prefix NODE_ENV : production

This is also missing a backslash. Also, why `--prefix`? This isn't a list.
```suggestion
        --set-default NODE_ENV production \
```
