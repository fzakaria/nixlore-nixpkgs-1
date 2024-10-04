From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Fri, 04 Oct 2024 03:54:44 +0000
Message-ID: <273875.c2392740352@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-2392740352
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I'm late to the `redumper` packaging party.

@leo60228 am I to understand that you are able to build it? As below my clangStdenv still has library path issues (same if I use GNU ld)
```
Running phase: buildPhase
[1/190] Scanning /build/source/generate_offsets.cc for CXX dependencies
warning: argument unused during compilation: '-fuse-ld=lld'
warning: argument unused during compilation: '-stdlib=libc++'
[3/190] Building CXX object CMakeFiles/generate_offsets.dir/generate_offsets.cc.o
clang++: warning: argument unused during compilation: '-fuse-ld=lld' [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
[12/190] Linking CXX executable generate_offsets/Threads.c.oK
FAILED: generate_offsets 
: && /nix/store/4rz4z2bkb68vwbdxcwq0jxh2fyhhiqkh-clang-wrapper-18.1.8/bin/clang++ -fuse-ld=lld -O2 -g -DNDEBUG -stdlib=libc++ -static CMakeFiles/generate_offsets.dir/generate_offsets.cc.o -o generate_offsets   && :
ld.lld: error: unable to find library -lc++
ld.lld: error: unable to find library -lm
ld.lld: error: unable to find library -lc
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/w50715li5j8rdv7yv51gdm92fqyw4swa-redumper-415.drv' failed with exit code 1;
       last 10 log lines:
       > clang++: warning: argument unused during compilation: '-fuse-ld=lld' [-Wunused-command-line-argument]
       > clang++: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
       > [12/190] Linking CXX executable generate_offsets/Threads.c.oK
       > FAILED: generate_offsets
       > : && /nix/store/4rz4z2bkb68vwbdxcwq0jxh2fyhhiqkh-clang-wrapper-18.1.8/bin/clang++ -fuse-ld=lld -O2 -g -DNDEBUG -stdlib=libc++ -static CMakeFiles/generate_offsets.dir/generate_offsets.cc.o -o generate_offsets   && :
       > ld.lld: error: unable to find library -lc++
       > ld.lld: error: unable to find library -lm
       > ld.lld: error: unable to find library -lc
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/w50715li5j8rdv7yv51gdm92fqyw4swa-redumper-415.drv'.
```
derivation
```nix
{ lib
, fetchFromGitHub
, clangStdenv
, cmake
, ninja
, llvmPackages
}:

clangStdenv.mkDerivation (finalAttrs: {
  pname = "redumper";
  version = "415";

  src = fetchFromGitHub {
    owner = "superg";
    repo = "redumper";
    rev = "build_${finalAttrs.version}";
    hash = "sha256-c5bVCIJMsFrn/Z6ufvm72Ro3d5JkqSeUfM/B1PQBg3g=";
  };

  cmakeBuildType = "RelWithDebInfo";
  nativeBuildInputs = [ cmake ninja llvmPackages.clang-tools llvmPackages.lld ];
  enableParallelBuilding = false;

  cmakeFlags = [
    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
    "-DREDUMPER_CLANG_LINK_OPTIONS=-static"
    "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
    "-DCMAKE_CXX_FLAGS=-fuse-ld=lld"
    "-G Ninja"
  ];

  buildPhase = ''
    cmake --build . -j 1
  '';

  meta = with lib; {
    homepage = "https://github.com/superg/redumper";
    description = "Low level CD dumper utility";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ hughobrien ];
    platforms = platforms.linux;
  };
})
```
