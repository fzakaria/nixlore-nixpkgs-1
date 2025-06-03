From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 22:43:01 +0000
Message-ID: <395169.c2937527409@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2937527409
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure that if you made some trivial change to `libarchive` unrelated to `ld64` (e.g. change the `pname` to `"libarchive-test"`) you would reproduce the same failure. Or just `nix build --rebuild nixpkgs#libarchive`. Building without the patch and without `--rebuild` doesn’t compare like‐for‐like, because Nix downloads the cached build that Hydra did instead.

The underlying reason is `com.apple.provenance` weirdness as documented in https://github.com/libarchive/libarchive/issues/2510.
