From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Sat, 31 May 2025 21:06:25 +0000
Message-ID: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
Currently it is possible to specify CPU architecture vector extensions that will be used when compiling using stdenv and gcc by setting `nixpkgs.hostPlatform.gcc.arch` and `nixpkgs.hostPlatform.gcc.tune`. This makes compiling all of nixpkgs optimized for a specific architecture easy. Rust also has support for compiling with vector extensions using `-C target-feature=...` flag for `rustc`, but is currently not possible to globally configure nixpkgs to apply these options when compiling rust crates.

## Solution
A additional configuration option could be added to `nixpkgs.hostPlatform.rust.platform` which mirror the options for `gcc.arch` and configure all rust packages and crates to be compiled using the correct `target-feature` configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412763
