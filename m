From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Sat, 21 Jun 2025 18:09:27 +0000
Message-ID: <418646.c2993703960@nixpkgs.nixlore.dev>
In-Reply-To: <418646@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#issuecomment-2993703960
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feedback addressed:
- no more `testSupport` callarg. branch on `finalAttrs.finalPackage.doCheck` instead (this is distinct from the toplevel `doCheck`, in that it's forced `false` whenever `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is false).
- deleted the `test/*.bmp` postInstall line.

confirmed that tests are still installed, and the package builds for native x86_64-linux & `pkgsCross.aarch64-multiplatform.sdl3`
