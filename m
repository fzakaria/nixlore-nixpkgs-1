From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Fri, 12 Jan 2024 19:29:50 +0000
Message-ID: <269015.rc1450847358@nixpkgs.nixlore.dev>
In-Reply-To: <269015.rc1449284428@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev> <269015.rc1449284428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#discussion_r1450847358
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -385,6 +389,7 @@ in stdenv.mkDerivation (commonAttrs // {
>      swiftpmMakeMutable swift-tools-support-core
>      substituteInPlace .build/checkouts/swift-tools-support-core/Sources/TSCTestSupport/XCTestCasePerf.swift \
>        --replace 'canImport(Darwin)' 'false'
> +    patch -p1 -d .build/checkouts/swift-tools-support-core -i ${./patches/force-unwrap-file-handles.patch}

I just follow the manual guidelines: https://nixos.org/manual/nixpkgs/unstable/#ssec-swiftpm-patching-dependencies. There is a configure phase inside the helper function: https://github.com/NixOS/nixpkgs/blob/00000001b4f4a57961f35ba1e0db5a4806a38ba2/pkgs/development/tools/swiftpm2nix/support.nix#L35
