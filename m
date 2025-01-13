From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 06:26:13 +0000
Message-ID: <373209.rc1912705507@nixpkgs.nixlore.dev>
In-Reply-To: <373209.rc1912536963@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev> <373209.rc1912536963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#discussion_r1912705507
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -101,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
>        gentium
>      ];
>    };
> +  env.LUA = "${finalAttrs.finalPackage.passthru.luaEnv}/bin/lua";

> Maybe we can add `strictDeps` here, no matter what is Nixpkgs' default.

I added strictDeps explicitly in my force push.
