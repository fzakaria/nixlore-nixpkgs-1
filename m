From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 03 Jun 2025 03:19:26 +0000
Message-ID: <412763.c2933241885@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2933241885
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 this is a great idea!

 Disclaimer: I don't know much about the rust nix infra. I think we might want the flag to be added [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L77). I think we'd have to feed the target cpu down from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6039) to [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/make-rust-platform.nix#L33). 

Note I did end up trying this on znver3 to confirm it takes effect and I seem to have different vector instructions sets in my rust binaries built with `rustPlatform.buildRustPackage` now according to elfx86exts. I'm not sure if this a good way to do things, but it seems to work? (note: I put this setting in `nixpkgs.config` instead of `nixpkgs.hostPlatform.*` and propagated it down as described above, which is absolutely not the right thing to do since it rebuilds everything instead of just rust packages as one probably wants). 

Is there a reason to want to mirror gcc.arch/gcc.tune instead of allowing something more broad? It could be convenient to have a globally observed list of RUSTFLAGS (e.g. if we wanted to globally add arbitrary flags to [rustc](https://doc.rust-lang.org/rustc/codegen-options/index.html?highlight=opt-level#opt-level) analogous to how gentoo allows the user to set RUSTFLAGS.

Similarly, stdenv tries to expose CFLAGS via `withCFlags`, though I have not been able to successfully override them. ([all the ways I've tried seem broken?](https://github.com/NixOS/nixpkgs/pull/144747)).  Strangely, variables like CXXFLAGS/LDFLAGS aren't exposed.
