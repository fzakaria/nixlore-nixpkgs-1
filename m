From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitwuzla: fix `kissat not compiled in` error
Date: Sun, 04 May 2025 15:04:44 +0000
Message-ID: <400299.c2849266788@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299#issuecomment-2849266788
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not build for me.
```
mesonConfigurePhase flags: --prefix=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0 --libdir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/lib --libexecdir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/libexec --bindir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/bin --sbindir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/sbin --includedir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/include --mandir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/share/man --infodir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/share/info --localedir=/nix/store/wj4qylm0fyrr9fcankqivbqlsxiw94k2-bitwuzla-0.7.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Ddefault_library=shared -Dcryptominisat=true -Dkissat=true -Dtesting=enabled
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: bitwuzla
Project version: 0.7.0
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20250322")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/bbp56ai8w43xkfisar83h37imjdlcx6r-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gmp found: YES 6.3.0
Has header "cadical.hpp" : YES 
Library cadical found: NO
Run-time dependency cadical found: YES 2.1.3
Found CMake: /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/bin/cmake (3.31.6)
Run-time dependency cryptominisat5 found: YES 5.11.21
Has header "kissat.h" : NO 
Run-time dependency kissat found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency kissat

src/meson.build:37:15: ERROR: Automatic wrap-based subproject downloading is disabled
```
I think you need kissat and not kissat.lib in buildInputs, and no kissat in nativeBuildInputs
