From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 11 May 2025 19:20:00 +0000
Message-ID: <406228.c2870058954@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-2870058954
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is an issue with nixpkgs. AFAICT this `lints.workspace = true` [only got added by 0.3.0](https://github.com/Jondolf/avian/blob/v0.3.0/crates/avian2d/Cargo.toml#L106), and at the same time the parent `Cargo.toml` also got a `lints` key, so it should be fine.

Without using your flake, I managed to build your repo successfully:
```ShellSession
$ # Start a shell with rustc nightly
$ nix shell github:nix-community/fenix/monthly#minimal.toolchain --override-input nixpkgs nixpkgs
$ rustc --version
rustc 1.88.0-nightly (b45dd71d1 2025-04-30)
$ cargo build
$ ./target/debug/rust_workspace_inheritance_test
Hello, world!
```

I think you need to set your `avian2d` dependency differently so that `buildRustPackage` understands:
```toml
# either
avian2d = "0.2.0"
# or
avian2d = { git = "https://github.com/Jondolf/avian.git", tag = "v0.2.0" }
```

Because:
> The `version` key always implies that the package is available in a registry, regardless of the presence of git or path keys.

Source: https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#the-role-of-the-version-key

Then I get `ERROR: cargoHash or cargoSha256 is out of date`. But with these `git` dependencies (which you do not need as the dependency exists at `crates.io`, you could do:
```nix
cargoLock = {
  lockFile = ./Cargo.lock;
  outputHashes = {
    "avian2d-0.2.0" = "sha256-12KzEOOGgW7gTU6ZMCnVcjOTTJlJNgjJTuaIJKN6ywc=";
  };
};
# instead of cargoHash
```

Or, instead, just use the `crates.io` dependency, and let cargo do the heavy lifting. When you don't use `git` dependencies, you can just say `cargoLock.lockFile = ./Cargo.lock;` and you never need to update any hash in `flake.nix`.

I hope I have informed you enough. Refer to the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#rust) for more information on how to use `buildRustPackage`.
