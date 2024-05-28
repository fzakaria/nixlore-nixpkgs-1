From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 15:55:56 +0000
Message-ID: <296697.rc1617550560@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617550560
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  ];
> +
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +    export STORE_PATH=$(mktemp -d)
> +    export NODE_OPTIONS="--max_old_space_size=4096"

Is this necessary? The frontend fails to build with a very unintuitive error, which on some sources say that this flag will fix because it's out of memory. Manually running `cd packages/frontend; pnpm build` (so that it actually shows its output rather than being mangled by the TTY-centric "overview" interface) shows that it's actually `v-code-diff` failing to build, as far as i can tell. Running that install script correctly makes this flag unnecessary for me.
