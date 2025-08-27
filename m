From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: building static packages requires static compiler
Date: Wed, 27 Aug 2025 21:28:38 +0000
Message-ID: <414824.c3229795367@nixpkgs.nixlore.dev>
In-Reply-To: <414824@nixpkgs.nixlore.dev>
References: <414824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414824#issuecomment-3229795367
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was brought up on Matrix. Basically the current Nixpkgs Zig infra just plainly does not support cross compilation, (including `pkgsStatic`, which is cross compiling to `musl` (Zig agrees in this case)). What we would need to fix:
 
- `nativeBuildInputs = [ zig_*.hook ];` oops splicing footgun https://github.com/NixOS/nixpkgs/issues/211340, might need to change all of those to `pkgsBuildHost.zig_*.hook`
- `zig_*.hook` doesn't pass a proper `-Dtarget=...`
- `zig_*.hook` doesn't pass a proper `-Ddynamic-linker=...`
- zig doesn't like `*-unknown-linux-{gnu,musl}` and insists on `*-linux-{gnu,musl}`, we need some sort of `*Platform.zigTarget`
- `zig build -Dtarget=...` ignores `NIX_LDFLAGS` (gives us binaries with improper `DT_RUNPATH`)
