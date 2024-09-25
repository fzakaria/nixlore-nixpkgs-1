From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpsl: don't depend on python when we cross compile
Date: Wed, 25 Sep 2024 11:07:47 +0000
Message-ID: <344211.rc1775029450@nixpkgs.nixlore.dev>
In-Reply-To: <344211.patch.8cbe9a8ca2d8@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev> <344211.patch.8cbe9a8ca2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211#discussion_r1775029450
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -655,6 +655,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>        nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [ sphinxHook python-docs-theme ];
>      };
>  
> +    availableOn = platform: !platform.isStatic && lib.meta.availableOn platform self;

Python can be built statically.  Even if it didn't, we could encode that using `badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ]`, with no need to invent a new helper.
