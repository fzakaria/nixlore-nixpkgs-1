From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-swift: init at 1.28.2
Date: Thu, 27 Jun 2024 12:14:54 +0000
Message-ID: <321607.c2194529639@nixpkgs.nixlore.dev>
In-Reply-To: <321607@nixpkgs.nixlore.dev>
References: <321607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321607#issuecomment-2194529639
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin builds fail due to `error: building of '/nix/store/9qd437z1qq2h1fvch8p88jdn80vmn72r-swift-5.8.drv^lib,man,out' from .drv file timed out after 3600 seconds`

The [`aarch64-linux` build fails](https://logs.ofborg.org/?key=nixos/nixpkgs.321607&attempt_id=0cc7df40-0585-43a3-95e4-280fb999ddc8) with `<module-includes>:1:10: note: in file included from <module-includes>:1: #include "CoreFoundation.h"`

The [`x86_64-linux` build fails](https://logs.ofborg.org/?key=nixos/nixpkgs.321607&attempt_id=f55a1d82-668e-4df3-9ca3-d591caa432f5) due to:
```
error: 'source': Invalid manifest (compiled with: ["/nix/store/jlpi1wiiqknd9jdqlwvi330j89wjy6b4-swift-wrapper-5.8/bin/swiftc", "-vfsoverlay", "/build/TemporaryDirectory.yxBOXV/vfs.yaml", "-L", "/nix/store/z4i1a12x0d5gqv2zxlcrvb8676mlxb87-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/z4i1a12x0d5gqv2zxlcrvb8676mlxb87-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-swift-version", "5", "-I", "/nix/store/z4i1a12x0d5gqv2zxlcrvb8676mlxb87-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-package-description-version", "5.6.0", "/build/source/Package@swift-5.8.swift", "-o", "/build/TemporaryDirectory.ALmySn/source-manifest"])
<unknown>:0: error: could not find module '_Concurrency' for target 'x86_64-pc-linux-gnu'; found: x86_64-unknown-linux-gnu, at: /nix/store/gl7r836wv97a12pvawrgz60f2v3gvk9r-swift-5.8-lib/lib/swift/linux/_Concurrency.swiftmodule
```
At first glance I'd like to assume that this is due to Swift build failures rather than failures introduced with the changes proposed in this PR.
