From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:51:00 +0000
Message-ID: <283989.c1912954614@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912954614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > a new version was released in december.
>
> Oh, really? They didn't tag it on GitHub. That would change things.
>
> I went digging around and found this: https://github.com/vgvassilev/cling/blob/v1.0/docs/ReleaseNotes.md. It indicates you can build Cling with LLVM 13.

I was messing around yesterday and put together the derivation below. i got it to build and hello world worked but was pulling header files from my system so still needed work (only tested on x64 linux)

default.nix
<pre>
{ lib
, stdenv
, cmake
, fetchFromGitHub
, ninja
, python3
, ncurses
, zlib
}:
let
  clingRepo = "cling";
  llvmRepo = "llvm-project";
in
stdenv.mkDerivation (finalAttrs: {
  pname = "cling2";
  version = "1.0";
  srcs = let owner = "root-project"; in [
    (fetchFromGitHub {
      inherit owner;
      repo = clingRepo;
      rev = "refs/tags/v${finalAttrs.version}";
      hash = "sha256-Ye8EINzt+dyNvUIRydACXzb/xEPLm0YSkz08Xxw3xp4=";
      name = clingRepo;
    })
    (fetchFromGitHub {
      inherit owner;
      repo = llvmRepo;
      #rev = "refs/tags/cling-llvm16-20231130-01";
      #hash = "sha256-h/cstR1z6SLooVcNUvT2FsY53bBsZbU81Wwi9AUZbOIr";
      rev = "refs/tags/cling-llvm13-20231016-01";
      hash = "sha256-Unw5RzYcVYJsViaM9t+QhuBXzTY/r6qo9TDzwZkFi5c=";
      name = llvmRepo;
    })
  ];
  sourceRoot = ".";
  postUnpack = ''
    chmod u+w -R .
  '';
  strictDeps = true;
  nativeBuildInputs = [
    cmake
    ninja
    python3
  ];
  buildInputs = [
    ncurses
    zlib
  ];
  cmakeDir = "../${llvmRepo}/llvm";
  cmakeFlags = [
    "-DLLVM_BUILD_TOOLS=OFF"
    "-DLLVM_ENABLE_PROJECTS=clang"
    "-DLLVM_EXTERNAL_CLING_SOURCE_DIR=../${clingRepo}"
    "-DLLVM_EXTERNAL_PROJECTS=cling"
    "-DLLVM_TARGETS_TO_BUILD=host;NVPTX"
  ];
  meta = with lib; {
    description = "The Interactive C++ Interpreter";
    homepage = "https://root.cern/cling/";
    license = with licenses; [ lgpl21 ncsa ];
    maintainers = with maintainers; [ thomasjm ];
    platforms = platforms.unix;
  };
})
</pre>

> Somewhat confusingly, the build instructions on [this page](https://root.cern/cling/cling_build_instructions/) mention a LLVM branch called `cling-llvm16` 🤔

using the latest cling rev on main and the the latest cling-llvm16 from the llvm fork will build in the above derivation and hello world works.

I saw @wegank working on this PR and was hoping it would solve all our problems.

> > do you have any suggestions on a good way to test?
>
> A good start would be to run the full sample Jupyter notebook provided by `xeus-cling`: https://github.com/jupyter-xeus/xeus-cling/blob/main/notebooks/xcpp.ipynb.

thanks!
