From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Sat, 08 Feb 2025 15:37:50 +0000
Message-ID: <373425.c2645790965@nixpkgs.nixlore.dev>
In-Reply-To: <373425@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#issuecomment-2645790965
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repeating what I wrote on Matrix for later reference:

The [Rust docs for BPF](https://github.com/rust-lang/rust/blob/33873b5f4dac431bf61246d7f55c1fc580fbb555/src/doc/rustc/src/platform-support/bpf-unknown-none.md) (not live yet, see https://github.com/rust-lang/rust/pull/135107) state that:

> Rust does not yet ship pre-compiled artifacts for this target. To compile for this target, you will either need to build Rust with the target enabled (see "Building the target" above), or build your own copy of core by using build-std or similar

So we unfortunately can't just remove `-Z build-std=core` to not require Rust nightly. What we can do though is add the required targets to rustc to get a prebuilt core library not requiring this parameter. In fact, we [already do this for wasm](https://github.com/NixOS/nixpkgs/blob/69efc5afaddde1fb0c66763dcde7049837e5b744/pkgs/development/compilers/rust/rustc.nix#L164).

In particular, we'd have to add `bpfel-unknown-none` and `bpfeb-unknown-none`. It likely makes sense to only enable these when `fastCross` is not enabled (as we do for wasm) and the target platform is Linux. Also of course, we should only enable the endianness required for the target arch.
