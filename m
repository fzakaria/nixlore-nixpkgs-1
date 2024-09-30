From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Mon, 30 Sep 2024 05:18:41 +0000
Message-ID: <343210.c2382133623@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2382133623
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I came up with, but it does not work yet (and I do not have any time in the next week to fix it). Note that it requires a patch for postFetch to work here, it is currently awaiting review: https://github.com/NixOS/nixpkgs/pull/339989

I think the idea is quite obvious, but I am not sure if it is really the way to go. But to me it seems simpler to use swift's own dependency management and build scripts instead of creating our own. 

```
{ lib, stdenv
, cmake
, coreutils
, glibc
, gccForLibs
, which
, perl
, libedit
, ninja
, pkg-config
, sqlite
, libxml2
, clang_18
, python4
, ncurses
, libuuid
, icu
, libgcc
, libblocksruntime
, curl
, rsync
, git
, libgit2
, fetchFromGitHub
, makeWrapper
, gnumake
, file
, openssl
, cacert
}:

let
  versions = {
    swift = "5.10";
  };

  python = (python3.withPackages (ps: [ps.six]));

in
stdenv.mkDerivation {
  pname = "swift";
  version = versions.swift;

  nativeBuildInputs = [
    cmake
    git
    makeWrapper
    ninja
    perl
    pkg-config
    python
    rsync
    which
  ];

  buildInputs = [
    curl
    glibc
    icu
    libblocksruntime
    libedit
    libgcc
    libuuid
    libxml2
    ncurses
    sqlite
    clang_18
  ];

  # TODO: Revisit what needs to be propagated and how.
  propagatedBuildInputs = [
    libgcc
    libgit2
    python
  ];

  propagatedUserEnvPkgs = [ git pkg-config ];

  hardeningDisable = [ "format" ]; # for LLDB

  src = fetchFromGitHub {
    owner = "swiftlang";
    repo = "swift";
    rev = "swift-${versions.swift}-RELEASE";
    fetchSubmodules = true;
    leaveDotGit = true; # otherwise, utils/update-checkout fails
    nativeBuildInputs = [ python git openssl cacert ];
    postFetch = ''
        export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
        mkdir -p $out/swift

        mv $out/.* $out/swift
        mv $out/* $out/swift || true

        $out/swift/utils/update-checkout --clone --clean --tag swift-${versions.swift}-RELEASE --source-root $out --skip-history -j1
        ls -lsa $out
    '';
    #sha256 = "sha256-JrewdK05fSEkaqsGxWQB2J9N7w6XYxV7qbUdKNKy110e8=";
  };

  configurePhase = ''
    # do nothing here
  '';

  buildPhase = ''
    ls -lsa
    pwd
    ls -lsa $out
    #swift/utils/build-script \
      --clean\
      --install-prefix $out \
      --install-all \
      --lto \
      --static-libxml2 \
      --static-zlib \
      --static-curl \
      --build-swift-static-stdlib \
      --build-swift-static-sdk-overlay \
      --build-swift-stdlib-static-print
  '';

  meta = with lib; {
    description = "The Swift Programming Language";
    homepage = "https://github.com/swiftlang/swift";
    maintainers = with maintainers; [  ]; # TODO update maintainers
    license = licenses.asl20;
    # Swift doesn't support 32-bit Linux, unknown on other platforms.
    platforms = platforms.linux;
    badPlatforms = platforms.i686;
    timeout = 86400; # 24 hours.
  };
}
```
