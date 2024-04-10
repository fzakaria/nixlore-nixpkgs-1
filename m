From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapRustc: wrap rustdoc
Date: Wed, 10 Apr 2024 17:08:35 +0000
Message-ID: <292777.c2048071969@nixpkgs.nixlore.dev>
In-Reply-To: <292777@nixpkgs.nixlore.dev>
References: <292777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292777#issuecomment-2048071969
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my rustc cross build: `nix build nixpkgs\#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.rustc.unwrapped`

Which for some reason comes without `rustdoc` so the `rm` fails in the wrapper script:

```
error: builder for '/nix/store/nhd62q4r63d6fxd3lyc8g507qmwh5wsj-rustc-wrapper-1.76.0.drv' failed with exit code 1;
       last 1 log lines:
       > rm: cannot remove '/nix/store/i8l4s3221bpzv5xf32zd0frvxffqq45y-rustc-wrapper-1.76.0/bin/rustdoc': No such file or directory
       For full logs, run 'nix log /nix/store/nhd62q4r63d6fxd3lyc8g507qmwh5wsj-rustc-wrapper-1.76.0.drv'.
error: 1 dependencies of derivation '/nix/store/j649h8zx7s7y2x4wm9hpgjpwdpz51f8i-python3.11-cryptography-42.0.3-aarch64-unknown-linux-gnu.drv' failed to build
```
