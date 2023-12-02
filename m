From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Sat, 02 Dec 2023 01:28:50 +0000
Message-ID: <271428.c1836981542@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-1836981542
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another day, another spurious flag from stdenv invading a static build.

```
configure flags: --prefix=/nix/store/zwgdqqvs8dvhf2asf1xszzj05ar845n0-cmake-minimal-static-x86_64-unknown-linux-musl-3.27.7 --parallel=12 CC=gcc CXX=g++ CXXFLAGS=-Wno-elaborated-enum-base --docdir=share/doc/cmake-minimal-3.27.7 --no-system-libs -- -DCMAKE_CXX_COMPILER:STRING=x86_64-unknown-linux-musl-c++ -DCMAKE_C_COMPILER:STRING=x86_64-unknown-linux-musl-cc -DCMAKE_AR:STRING=/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ar -DCMAKE_RANLIB:STRING=/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ranlib -DCMAKE_STRIP:STRING=/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-strip -DCMAKE_USE_OPENSSL:BOOL=FALSE -DBUILD_CursesDialog:BOOL=FALSE --enable-static --disable-shared --disable-shared
```

This `--disable-shared` is passed over a (locally bootstrapped) cmake, and cmake does not recognize it

In other words, the configure script **is not** an Autoconf-compatible configure script!

Back to the blueprints...
