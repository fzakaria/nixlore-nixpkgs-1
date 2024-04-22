From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a Nixpkgs system for non-NixOS Linux and NetBSD
Date: Mon, 22 Apr 2024 15:55:55 +0000
Message-ID: <306038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306038
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to build applications for normal Linux boxes using Nix, ideally with minimal rebuilds.

e.g. set the dynamic linker in wrappers to `/usr/lib/ld-linux-x86_64-64.so.2` or equivalent.


For C/C++, this needs to change:
https://github.com/NixOS/nixpkgs/blob/06fc87533759bb6243ca4114a1edd7f7d8068396/pkgs/build-support/bintools-wrapper/default.nix#L111-L133

I haven't looked at the Rust, Zig and Go wrappers in detail.

Next step would be to have some way of dynamically loading libraries from `/usr/lib` but it doesn't need to be upstream in Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306038
