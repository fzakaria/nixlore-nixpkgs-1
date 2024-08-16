From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Fri, 16 Aug 2024 13:06:20 +0000
Message-ID: <334662.rc1719816845@nixpkgs.nixlore.dev>
In-Reply-To: <334662.rc1717348222@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev> <334662.rc1717348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#discussion_r1719816845
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
> @@ -0,0 +1,555 @@
> [...]
> +          # perspective).
> +          "--emulator=${emulator}"
> +        ]
> +        ++ lib.optionals (lib.versionOlder version "19") [ "--without-dtrace" ]
> +        ++ lib.optionals finalAttrs.slim [
> +          "--without-npm"
> +          "--without-corepack"
> +        ];

I assume Debian does that because they build Node.js with `--without-{npm,corepack}`.
https://salsa.debian.org/js-team/nodejs/-/blob/94873a3915ac88b3f423c44a44e90db939a151ad/debian/rules#L26-27
