From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Wed, 14 Aug 2024 17:56:39 +0000
Message-ID: <334662.rc1717348222@nixpkgs.nixlore.dev>
In-Reply-To: <334662.patch.0cc2ff6dc8fa@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev> <334662.patch.0cc2ff6dc8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#discussion_r1717348222
X-GitHub-Login: aduh95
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

Not sure about this change, I've been using the `-slim` versions and been using Corepack to let me download package managers. If we remove Corepack, that would be quite a breaking change for me.
