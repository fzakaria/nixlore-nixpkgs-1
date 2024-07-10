From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 19:55:27 +0000
Message-ID: <262131.c2221315768@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2221315768
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demo: https://github.com/n8henrie/nix-rust-debug-info

TLDR: 

```nix
{
  lib,
  stdenv,
  rustPlatform,
}:
let
  inherit (rustPlatform) buildRustPackage cargoInstallHook;
  buildType = "debug";
in
buildRustPackage (
  {
    inherit ((builtins.fromTOML (builtins.readFile ./Cargo.toml)).package) name;
    inherit buildType;
    dontStrip = true;
    version = "0.0.1";
    src = ./.;
    cargoHash = "sha256-liwY1EAeCA+0y+GegJdqV3PKzVHN9noD6L5lplqgrus=";
  }
  // lib.optionalAttrs (buildType == "debug" && stdenv.isDarwin) {
    RUSTFLAGS = "-C split-debuginfo=packed";
    postInstall = "cp -RL ./target/${cargoInstallHook.targetSubdirectory}/debug/*.dSYM $out/bin/";
  }
)
```
