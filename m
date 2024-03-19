From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Tue, 19 Mar 2024 17:25:45 +0000
Message-ID: <290611.c2007748086@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-2007748086
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems indeed that some old [OSX headers mistakenly define `SIZE_MAX` as 'unsigned long long'](https://lists.nongnu.org/archive/html/qemu-block/2016-10/msg00326.html). This is incompatible with the skia version used by neovide in nix 23.11 and later, in particular [this line](https://github.com/google/skia/blob/8de5145ce309fec6da19b6c7d06a48e2acc57f1d/include/private/base/SkTArray.h#L523) (and maybe others).

As far as I understand, the issue manifests only on `x86_64-darwin` since it seemingly still defaults to Apple's 10.12 SDK, while `aarch64-darwin` uses the 11.0 SDK. I tried to work around this using some input from #239384. In particular:
* instead of setting `stdenv = clangStdenv;` in `…/neovide/default.nix` I tried to use `overrideSDK` together with a patch to `make-rust-platform.nix` (as described in [this comment](https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1909437265) by @reckenrode).
* use `darwin.apple_sdk_11_0` instead of `darwin.apple_sdk` in `…/neovide/default.nix`

While it seemingly gets the builder further, it still fails with similar issues. Probably some other dependency still draws in the old SDK? Or maybe I'm doing something wrong…
