From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 30 May 2025 15:03:59 +0000
Message-ID: <402102.rc2116098027@nixpkgs.nixlore.dev>
In-Reply-To: <402102.rc2116002436@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev> <402102.rc2116002436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#discussion_r2116098027
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -3407,38 +3409,6 @@ self: with self; {
> [...]
> -        "relro"
> -      ];
> -      strictDeps = true;
> -      nativeBuildInputs = [ pkg-config ];
> -      buildInputs = [ xorgproto ];
> -      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> -      meta = {
> -        pkgConfigModules = [ ];

> So far I removed the pkg-config test from the packages that don't have any pkg-config modules.
> Whats the chance an old xorg package sees any significant development, like a pkg-config module being added?

Makes sense. I'm happy either way, just wanted to see if you had any thoughts about it.

> Actually why is this test not part of the default `mkDerivation`?

Probably because nobody thought to do it.
