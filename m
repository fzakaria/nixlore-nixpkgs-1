From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:02:45 +0000
Message-ID: <296697.rc1617559684@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617559684
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/data
> +
> +      mkdir -p $out/data/packages/client
> +      ln -s /var/lib/sharkey $out/data/files
> +      ln -s /run/sharkey $out/data/.config
> +      cp -r locales node_modules built fluent-emojis tossface-emojis sharkey-assets packages package.json pnpm-workspace.yaml $out/data

Some of these files are nonexistent. Why are we selecting them in such a fragile way?
```suggestion
      cp -r * $out/data
```
