From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Sun, 23 Jun 2024 21:45:02 +0000
Message-ID: <318674.c2185332219@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2185332219
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that will just put us in the same situation as with the patch - falling back to the unwrapped clang will give you a clang that can't find its stdlib headers. Also not sure how much I like the idea of making `--target` act like a cliff edge, drastically changing behaviour.

The _quickest_ thing to do here is to add `hardeningDisable = [ "zercallusedregs" ]` to `rustc`. That will take us back to the situation before this breakage.

The "most correct" thing is probably to do something like point the build process at `pkgsCross.wasi32.stdenv.cc` for its wasm compiler, allowing any logic around choice of flags to continue to operate in nix through `hardeningUnsupportedFlagsByTargetPlatform`. But that adds a lot of new build-time-dependencies.

What we really want I reckon is to re-wrap our existing `clang-unwrapped` compiler with a wasm platform, requiring fewest additional builds.

What I can't figure out though is why this isn't a problem on linux/gcc.
