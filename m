From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Fri, 16 Aug 2024 12:43:05 +0000
Message-ID: <334662.rc1719793488@nixpkgs.nixlore.dev>
In-Reply-To: <334662.rc1717348222@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev> <334662.rc1717348222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#discussion_r1719793488
X-GitHub-Login: emilazy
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

I think we would not want to add another variant built by Hydra for every Node version, so we would still need to decide what “slim” means, and in that case I’m not sure there’s a benefit to having the additional flag.

Is there any chance that we could simply separate out npm and Corepack into separate derivations so they don’t need to rebuild the whole Node.js?
