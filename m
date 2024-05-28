From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 15:59:24 +0000
Message-ID: <296697.rc1617555241@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617555241
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  installPhase =
> +    let
> +      libPath = lib.makeLibraryPath ([
> +        jemalloc
> +        ffmpeg-headless
> +        stdenv.cc.cc.lib
> +      ]);

We also need to add a binary path for `nodePackages.pnpm` and `bash`, because they are used in the npm scripts of Sharkey (e.g. `pnpm migrateandstart` will use shell scripting `&&` to run `pnpm migrate && pnpm start`; in particular, `pnpm` isn't qualified here so it needs to be in PATH, even if we qualify it fully for direct invocations)
