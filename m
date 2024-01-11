From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Thu, 11 Jan 2024 19:07:48 +0000
Message-ID: <269015.rc1449284428@nixpkgs.nixlore.dev>
In-Reply-To: <269015.patch.56aa31d0b48e@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev> <269015.patch.56aa31d0b48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#discussion_r1449284428
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -385,6 +389,7 @@ in stdenv.mkDerivation (commonAttrs // {
>      swiftpmMakeMutable swift-tools-support-core
>      substituteInPlace .build/checkouts/swift-tools-support-core/Sources/TSCTestSupport/XCTestCasePerf.swift \
>        --replace 'canImport(Darwin)' 'false'
> +    patch -p1 -d .build/checkouts/swift-tools-support-core -i ${./patches/force-unwrap-file-handles.patch}

Can it be converted to `patchFlags` (https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#patchflags-var-stdenv-patchflags)?
