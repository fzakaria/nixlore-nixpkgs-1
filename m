From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Tue, 23 Apr 2024 16:12:00 +0000
Message-ID: <303400.c2072840193@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2072840193
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix packages are normally built from source by [Hydra](https://hydra.nixos.org/build/196107287/download/1/hydra/) and then cached by it. This allows users to retrieve binaries directly (from a trusted cache, such as hydra) and *fall back* to building from source if they need to. Typically this happens when you try to build e.g. old software, build for a different architecture that is not yet built automatically, or just want to be extra safe and not trust any cache. It's sometimes quite useful that many parts can evaluate from source :)

I currently create a wrapper for `jreleaser-cli`, which I think is all the wrapper scripts you need to run the software? I also marked the package as being Apache 2.0 in the meta tags, so I think it should be fine to exclude the LICENSE file itself.
