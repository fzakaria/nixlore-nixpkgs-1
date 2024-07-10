From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 18:00:48 +0000
Message-ID: <262131.c2221129727@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2221129727
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, instead of manually using `dsymutil`, it looks like `RUSTFLAGS='-C split-debuginfo=packed' cargo build` also creates the separate `.dSYM` files, so this also works (and doesn't require bringing in llvmPackages):

```console
{ rustPlatform }:
rustPlatform.buildRustPackage {
  pname = "foo";
  buildType = "debug";
  dontStrip = true;
  version = "0.0.1";
  src = ./.;
  cargoHash = "sha256-p1UJmkerUpvbkZKZYPpqMixWdL3mHSwYsiHo14AUih8=";
  RUSTFLAGS = "-C split-debuginfo=packed";
  postInstall = ''
    cp -RL ./target/aarch64-apple-darwin/debug/*.dSYM $out/bin/
  '';
}
```
