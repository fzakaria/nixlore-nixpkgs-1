From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove patchelf from stdenv
Date: Fri, 06 Dec 2024 09:41:34 +0000
Message-ID: <362353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362353
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was on a retreat with Guix people, I learned they are actually not using patchelf in their standard builder, because their [linker wrapper](https://packages.guix.gnu.org/packages/ld-gold-wrapper/0/) is smart enough to construct the rpath during linking correctly in the first place. We should do the same as it will greatly help with patchelf maintenance. Moving patchelf out of stdenv means, that regression testing will become a lot easier because of scope reduction.
We could also potentially rewrite patchelf in a memory-safe language that is easier to work with.
Currently patchelf does a lot of scary pointer arithmetic.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362353
