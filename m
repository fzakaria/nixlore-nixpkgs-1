From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: mark cross as broken
Date: Wed, 04 Jun 2025 21:48:12 +0000
Message-ID: <413838.rc2127496547@nixpkgs.nixlore.dev>
In-Reply-To: <413838.patch.301880e89d66@nixpkgs.nixlore.dev>
References: <413838@nixpkgs.nixlore.dev> <413838.patch.301880e89d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413838#discussion_r2127496547
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
> @@ -141,6 +141,7 @@ rustPlatform.buildRustPackage rec {
>        pmw
>      ];
>      mainProgram = "lighthouse";
> -    broken = stdenv.hostPlatform.isDarwin;
> +    # can't compile build script with host libraries
> +    broken = stdenv.hostPlatform.isDarwin || stdenv.buildPlatform.config != stdenv.hostPlatform.config;

Could this use `lib.systems.equals`?
