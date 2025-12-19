From: "luveti" <luveti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: not setting `CARGO_ENCODED_RUSTFLAGS`
Date: Fri, 19 Dec 2025 19:16:24 +0000
Message-ID: <413866.c3676224572@nixpkgs.nixlore.dev>
In-Reply-To: <413866@nixpkgs.nixlore.dev>
References: <413866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413866#issuecomment-3676224572
X-GitHub-Login: luveti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For our use case of:
```toml
image = { version = "0.25.9", features = ["avif-native"] }
```

I had to set `defaultCrateOverrides` to the following:
```nix
callPackage ./Cargo.nix {
  buildRustCrateForPkgs =
    pkgs:
    pkgs.buildRustCrate.override {
      defaultCrateOverrides = pkgs.defaultCrateOverrides // {
        av-scenechange = attrs: {
          preConfigure = ''
            export CARGO_ENCODED_RUSTFLAGS="$RUSTFLAGS"
          '';
        };

        rav1e = attrs: {
          preConfigure = ''
            export CARGO_ENCODED_RUSTFLAGS="$RUSTFLAGS"
          '';
        };
      };
    };
};
```
