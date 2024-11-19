From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
Date: Tue, 19 Nov 2024 01:26:16 +0000
Message-ID: <354107.c2484515232@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107#issuecomment-2484515232
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a whole thing written up but my browser ate it, so, in short:

* `{pkgsLLVM.hello,firefox,firefox-beta,firefox-devedition,firefox-esr-128,thunderbird,thunderbird-128,librewolf,floorp}` build successfully on `aarch64-linux`, covering Rust, WASI, Mesa, and consequently most of the LLVM surface of a typical Linux desktop.
* Successfully bootstraps on `x86_64-darwin`.
* Everything we’ve fixed here builds on `aarch64-darwin`, and I also built `{nodejs_22,openpam,emacs{28,29},fontforge,swift,man-db,boost,abseil-cpp}` to check that we didn’t need more fixes from Randy’s old branch. @paparodeo has built a ton of stuff on `aarch64-darwin` including OCaml ecosystem things.

There’s bound to be regressions, but I think this is as ready as it’ll ever be. I wish I understood why we need the Firefox workaround, but it works. I believe the only known regression at this point is `nodejs_{18,20}` https://github.com/NixOS/nixpkgs/pull/356408 still needs review and it’d be nice to devendor Zlib there, but it doesn’t affect any default Node versions as of this `staging` cycle so it can wait until after this is merged.

It may or may not be easier to review this as the constituent PRs that went into it.
