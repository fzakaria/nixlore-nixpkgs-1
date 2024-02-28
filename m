From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Wed, 28 Feb 2024 15:03:06 +0000
Message-ID: <290611.c1969176671@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-1969176671
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pitkling It'd be great if you could try if you could try building https://github.com/neovide/neovide from source without nix fetching skia (e.g. using my [rust `shell.nix`](https://github.com/MultisampledNight/configs/blob/cb2699ef1753a270deb049c1f2bbb824bbea3767/nix/shells/rust/default.nix))! In that scenario, `rust-skia` should fetch a skia binary instead, it'd be interesting to know if that one works. (I guess it should, since no incorrect C++ stdlib is linked, but who knows.)

@MultisampledNight Alright, I tried to compile Neovide 0.12.2 from source using a [variant](https://gist.github.com/pitkling/bc991fce469a40129bf31223f814a99a#file-shell-nix) of your `shell.nix` and the [instructions](https://neovide.dev/installation.html#mac-source) from the Neovide homepage. I first tested it on my M1 Mac (aarch64-darwin), where it builds fine. However, on my x86_64-darwin Mac, there is a (again skia-related) linker error. See [here](https://gist.github.com/pitkling/bc991fce469a40129bf31223f814a99a#file-neovide-0-12-2-source-build-failure-log) for the log.

There are some linker warnings about artifacts being built for a newer macOS version (10.13) than being linked (10.12). Not sure how severe these are (my system is 13.6.4). The actual errors are about several undefined symbols architecture x86_64, like for example `operator new(unsigned long)`. Might this be related to the error in the nix build?
