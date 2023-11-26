From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static compiling rust for aarch64-unknown-linux-musl results in undefined reference to `getauxval'
Date: Sun, 26 Nov 2023 15:17:58 +0000
Message-ID: <264687.c1826811183@nixpkgs.nixlore.dev>
In-Reply-To: <264687@nixpkgs.nixlore.dev>
References: <264687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264687#issuecomment-1826811183
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future readers that are just hoping to make a statically linked aarch64-linux rust-based executable that depends on openssl, after a bunch of trial and error I got the following flake to successfully build; the keys were:

- don't include `isStatic`
- do include `RUSTFLAGS = ["-Ctarget-feature=+crt-static"];`
- do include `glibc.static` and `pkgsStatic.openssl` in your `buildInputs`
    - I found the asymmetry here very confusing -- why not `pkgsStatic.glibc` or `openssl.static`?

```nix
{
  description = "https://github.com/NixOS/nixpkgs/issues/264687";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/59e7944d2a7d49264525dd6d9a91a3d86b0f0526";
  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
      crossSystem = {
        config = "aarch64-linux";
        rustc.config = "aarch64-unknown-linux-gnu";
      };
    };
  in {
    packages.x86_64-linux.default = pkgs.rustPlatform.buildRustPackage {
      name = "nixpkgs-issue-264687-example";
      version = "0.0";
      src = ./.;
      cargoLock.lockFile = ./Cargo.lock;
      RUSTFLAGS = ["-Ctarget-feature=+crt-static"];
      nativeBuildInputs = [pkgs.pkg-config];
      buildInputs = with pkgs; [
        glibc.static
        pkgsStatic.openssl
      ];
    };
  };
}
```

Aside from the above, the only other change required to get `nix-index` to statically compile for aarch64-linux was to depend on `pkgsStatic.sqlite` instead of `sqlite`.

However, this is all for `aarch64-unknown-linux-gnu`; I would still like to be able to compile for `musl` as well if possible, so I'll leave this issue open for the time being.
