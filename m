From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Fri, 16 Aug 2024 12:35:03 +0000
Message-ID: <334662.rc1719785351@nixpkgs.nixlore.dev>
In-Reply-To: <334662.rc1717348222@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev> <334662.rc1717348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#discussion_r1719785351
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

I don’t think slim versions were supposed to contain any bundled node_modules, be that npm or corepack. Corepack was added in v16.9.0, v14.19.0 (https://nodejs.org/api/corepack.html) and IIRC nodejs-slim was introduced before that.

>I've been using the -slim versions and been using Corepack to let me download package managers. If we remove Corepack, that would be quite a breaking change for me.

Is there any reason for using nodejs-slim over normal nodejs package? There shouldn’t be any difference between them aside from missing npm. We also have separate corepack package in Nixpkgs that IIRC you’ve reviewed some time ago.
