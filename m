From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Fri, 16 Aug 2024 13:29:55 +0000
Message-ID: <334662.rc1719844826@nixpkgs.nixlore.dev>
In-Reply-To: <334662.rc1717348222@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev> <334662.rc1717348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#discussion_r1719844826
X-GitHub-Login: dotlambda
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

> We could have `nodejs` be a wrapper around `nodejs-slim` + `npm` + `corepack` or something, so that the dependencies still work out.

What's the advantage compared to adding `npm` to a few packages? I doubt it's even that many because `buildNpmPackage` would obviously still come with `npm` by default and other packages tend to use yarn or pnpm.
