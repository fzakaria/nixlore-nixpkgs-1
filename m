From: "nicolas-guichard" <nicolas-guichard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 19:40:35 +0000
Message-ID: <348832.c2414860244@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2414860244
X-GitHub-Login: nicolas-guichard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also hitting this, using fenix with:
```
pkgs = nixpkgs.legacyPackages.${system}.extend fenix.overlays.default;

rustToolchain = pkgs.fenix.combine (with pkgs.fenix; [
  stable.toolchain
  targets.wasm32-unknown-unknown.stable.rust-std
]);

buildRustPackage =
  (pkgs.makeRustPlatform {
    cargo = rustToolchain;
    rustc = rustToolchain;
  })
  .buildRustPackage;
```

This broke as of https://github.com/NixOS/nixpkgs/commit/0852f8eb8481cfa310a131017a0e73f2333c8bba.
