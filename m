From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 16 Dec 2024 23:02:51 +0000
Message-ID: <365057.c2547063920@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2547063920
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin’s toolchain is mostly LLVM. It uses clang. It uses most LLVM bintools except for a handful of things:

* `ld64`. Other linkers aren’t yet drop-in replacements. It could be changed to ld-prime if the source is ever released (which I doubt it will be) or another linker if it improves enough. The linker value is currently `cctools`, but that’s not really right. cctools has a linker, but it’s not built. I believe it’s ld64’s predecessor.
* `lipo` and `install_name_tool`. LLVM has replacements, but they crash (`llvm-lipo` crashes in Meson’s test suite) or are missing features (`llvm-install-name-tool` does not support `LC_REEXPORT_DYLIB`).
* `llvm-ranlib` is not a drop-in replacement for `ranlib` from cctools, though this could probably be patched around.
* `gperf` is included just because, though it’s probably not needed in `darwin.binutils`. `codesign_allocate` can probably be dropped. Those who need it can get it from cctools directly.

How would Darwin be represented in this taxonomy? `toolchain` = `apple`, `cc` = `clang`, `bintools` = `llvm`, `linker` = `ld64`?
