From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Wed, 04 Jun 2025 23:08:25 +0000
Message-ID: <343210.c2941878079@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2941878079
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My extremely WIP branch is here: https://github.com/reckenrode/nixpkgs/tree/swift-update

This branch contains a number of separate PRs merged into it and a bunch of messy commits on top of those, including:

* LLVM 19 to 20 bump (required by Swift 6.1 due to needing compiler-rt API only upstreamed in LLVM 20);
* The Darwin min version bump to 14.0;
* WIP update to the 15.5 SDK and source releases;
* The GHC `com.apple.provenance` fix; and
* The switch to the Darwin system libc++.

I’m currently working on cleaning up the commits, but I figured people might want to play with it in the meantime. It’s messy though. Linux support is a WIP. It fails during the build of Swift 5.10.1 due to not finding `libz.so.1`.

Some notes:

* Both Swift 5.10.1 and Swift 6.1.1 are packaged. The former is needed to bootstrap the latter.
* Swift is not wrapped. `NIX_SWIFTFLAGS_COMPILE` is no longer supported. Use `swiftpmFlags` to pass args via SwiftPM or the appropriate flags for your build system.
* `fetchSwiftPMDeps` has been introduced as a replacement for `swiftpm2nix`. See some of the Swift packages for examples of use. You don’t need to copy `Package.resolved` if your package already has one.
* Swift Build is a recent snapshot of the 6.2 pre-release branch. I’m working towards getting it useful for building Xcode projects, but it’s no where close enough for that yet.
* I’m experimenting with moving some of the libs to the `by-name` hierarchy (swift-cmark and swift-corelibs-libdispatch).
* The repl doesn’t work. There’s no LLDB. Stuff is still WIP.
