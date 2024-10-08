From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 01:04:09 +0000
Message-ID: <346968.c2398362702@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2398362702
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I be testing on the target branch of this PR?

This is a follow up PR (hence draft) for the Darwin refactor in https://github.com/NixOS/nixpkgs/pull/346043. It also depends on https://github.com/NixOS/nixpkgs/pull/346947 to fix the Swift build after the refactor is merged. You probably want to test on the target branch with the Swift PR and this one applied.

### Background

The Darwin refactor significantly changes how SDKs work in nixpkgs. Instead of having individual frameworks that you need to add, the stdenv has a default SDK (10.12 and 11.3 for x86_64-darwin and aarch64-darwin respectively). The old frameworks have been converted into stubs for evaluation compatibility purposes. The only time you will need to worry about the SDK is when you want to change the default, which you do by adding it as a package.

The Darwin SDK provides all frameworks together and propagates certain packages that it builds from source (like libiconv and libresolv). It is also set up to work with xcbuild and provides `xcrun` in the stdenv, so it is no longer necessary to override xcbuild to change the SDK version. In many cases, packages that try to find executables using `xcrun` should just work (e.g., `xcrun --find clang` will return the clang from the stdenv).

As a consequence of providing a full SDK, some changes are needed to packages. Swift framework overlays are located at `$SDKROOT/usr/lib/swift` (per a normal SDK). Clang would normally be able to find them there, but clang in nixpkgs is patched to ignore `$SDKROOT/usr` paths by default. The Swift wrapper will take care of that, but the .NET build invokes clang not Swift, so it needs the path added.

### Other Items of Interest

This is one of the few packages that uses darwin.ICU. It has been upgraded to 74221, which is the version shipped in macOS 15 and corresponds roughly to ICU 74.2. It has been refactored to build like the standard, top-level icu package (with all the same dev outputs and dylibs) with a compatibility `libicucore.A.dylib`.

Going forward, the Darwin source releases will be updated regularly as Apple releases updates. darwin.ICU may be made the default, top-level icu for Darwin in 25.05 (like darwin.libiconv is currently).
