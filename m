From: "cathaysia" <cathaysia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override cargo build command
Date: Fri, 02 Aug 2024 06:13:56 +0000
Message-ID: <331687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331687
X-GitHub-Login: cathaysia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying build my rust project by nix, and I want build project by `cargo zigbuild`, But currently there is no such feature:

https://github.com/NixOS/nixpkgs/blob/63c3b5e06fa0f877f974ef92dfe90d38e6c9737d/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L40

Another problem was that I tried to install dependencies using buildInputs, but the dependencies were not added to the PATH:


```nix
"${cargo.package.name}_static" = pkgs.rustPlatform.buildRustPackage {
  pname = cargo.package.name;
  version = cargo.package.version;
  cargoLock.lockFile = ./Cargo.lock;
  src = pkgs.lib.cleanSource ./.;
  buildPhase = ''
    export PATH=${pkgs.cargo-zigbuild}/bin:$PATH
    cargo zigbuild --offline --profile release
  '';
  buildInputs = with pkgs;[
    cargo-zigbuild
  ];
};

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331687
