From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo `build/.cargo/config` deprecation note
Date: Tue, 11 Feb 2025 19:13:20 +0000
Message-ID: <334857.c2651832860@nixpkgs.nixlore.dev>
In-Reply-To: <334857@nixpkgs.nixlore.dev>
References: <334857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334857#issuecomment-2651832860
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whs-dot-hk this should do it:

```
  postConfigure = ''
    # duplication of 'cargo-vendor-dir' caused by relative path in
    # https://github.com/NixOS/nixpkgs/blob/7f13fd4e7960fe2cefaba1048ea1885014311635/pkgs/build-support/rust/import-cargo-lock.nix#L234
    CARGO_VENDOR_DIR=$(realpath ../cargo-vendor-dir)
    substituteInPlace ../.cargo/config.toml --replace-fail "cargo-vendor-dir" "$CARGO_VENDOR_DIR"
    substituteInPlace ../cargo-vendor-dir/.cargo/config.toml --replace-fail "cargo-vendor-dir" "$CARGO_VENDOR_DIR"
    rm $CARGO_VENDOR_DIR/*/Cargo.lock
  '';
```
