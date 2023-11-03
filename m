From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Fri, 03 Nov 2023 17:48:20 +0000
Message-ID: <265121.c1792880709@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1792880709
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think I overcomplicated it. Using `depsBuildBuild = [ stdenv ]` will get `pkgsBuildBuild.stdenv`, which is indeed incorrect as it has the wrong target platform, but these derivations just want the compiler so the platforms attached to the stdenv don't really matter as long as the compiler is correct. `buildPackages.stdenv.cc` == `pkgsBuildBuild.gcc` (absent overrides), and `pkgsBuildBuild.stdenv.cc` should also end up as the same compiler as `pkgsBuildBuild.buildPackages == pkgsBuildBuild`.

All that said, changing the dependency from the compiler to all of `stdenv` is a bit surprising as we don't want any of the rest of the standard build tools, just the compiler. Also, does it even *work*? `stdenv` provides the build tools by manipulating `PATH` inside of the `setup` script. Merely depending on `stdenv` shouldn't actually do anything useful.
