From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Thu, 10 Oct 2024 00:35:38 +0000
Message-ID: <342188.c2403671914@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#issuecomment-2403671914
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDL packages need to be put in both buildInputs and nativeBuildInputs, especially with strictDeps set as true.

Would be interesting to know why that is; which executable of SDL gets executed here.

This edge-case can be handled by bespoke logic though while everything else still gets handled generically.

> I don't know if splicing will break (no one does)

I don't see how this would break splicing? The pkgs in `packages` are still spliced; nothing un-spliced them.

> I am unable to remember if buildInputs receive either `pkgs.sdl` or `buildPackages.sdl`...

buildInputs are depsHostTarget but we don't call them that for historical reasons.

buildPackages are pkgsBuildHost but we don't call them that for ??? reasons.

Therefore, buildPackages don't go into buildInputs. (pkgs == pkgsHostTarget)
