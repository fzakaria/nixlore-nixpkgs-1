From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Thu, 30 Nov 2023 08:39:44 +0000
Message-ID: <267311.c1833323498@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1833323498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default when cross compiling QT builds all binaries that are marked in their .pro files with `option(host_build)` for the build platform instead of the host platform, and those binaries end up in the dev outputs (maybe not only there) of packages intended for the host platform.

Hey I'm very in favor of this in principle, but it needs buy-in from the QT maintainers -- in other words, the native builds would need separation too.  There's already way too much divergence between the cross and native build paths.


> While there is some expectation of this situation in Nix [1], it prevents us from easily swapping natively and cross built dependencies

I don't think you can really expect to swap cross-built and native-built packages in nixpkgs.  It might work by accident but if so it's going to break randomly... it's not something that's expected to work and keep working.  In the long run we need `ca-derivations` in order to make that work.
