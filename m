From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 19:46:15 +0000
Message-ID: <396356.c2781059989@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2781059989
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah turns out both `nix why-depends` and (until recently) my `nix-check-deps` really did not appreciate overrides.

Since https://github.com/LordGrimmauld/nix-check-deps/commit/7259ce9ba45d8a6f40e3e8ab9d0adfa110a09a0a (and later patches) it now reports without any false positives on gnutls:
```bash
cargo run --release -- nixpkgs#gnutls --check-headers
   Compiling nix-check-deps v0.1.0 (/home/grimmauld/coding/nix-check-deps)
    Finished `release` profile [optimized] target(s) in 4.14s
     Running `target/release/nix-check-deps 'nixpkgs#gnutls' --check-headers`
/nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv has unused dependency: /nix/store/i6q71gil1gmdjrdklif65crg4mjz1kp3-lzo-2.10.drv
/nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv has unused dependency: /nix/store/rv0qibsx7byi9hk2ql2p6c62jwk8lhaf-lzip-1.25.drv
```

So yeah, both `gettext` and `libidn2` is used *somewhere*. Which means the `lzip` and `lzo` drops are all one can do here, and both of those commits are pushed already.
