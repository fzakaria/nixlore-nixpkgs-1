From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Wed, 27 Mar 2024 20:18:44 +0000
Message-ID: <293032.c2023894017@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-2023894017
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the changes proposed in this PR are rebased onto the current master then the build fails on aarch64 with:

Jup, I'm seeing this as well. The error comes from [this line in TSCUtility](https://github.com/apple/swift-tools-support-core/blob/930e82e5ae2432c71fe05f440b5d778285270bdb/Sources/TSCUtility/Triple.swift#L215), and the error message `Raw compiler output: ` seems to indicate  shows that `swiftc -print-target-info` output an empty string, but I can't replicate that at all:

```
$ git switch update-refactor-dockutil
$ git rebase master
$ nix build .#swift
$ result/bin/swiftc -print-target-info
{
  "compilerVersion": "Swift version 5.8 (swift-5.8-RELEASE)",
  "target": {
    "triple": "arm64-apple-macosx11.0",
    "unversionedTriple": "arm64-apple-macosx",
    "moduleTriple": "arm64-apple-macos",
    "swiftRuntimeCompatibilityVersion": "5.3",
    "compatibilityLibraries": [
      {
        "libraryName": "swiftCompatibilityConcurrency",
        "filter": "all"
      },
      {
        "libraryName": "swiftCompatibility56",
        "filter": "all"
      }
    ],
    "librariesRequireRPath": true
  },
  "paths": {
    "runtimeLibraryPaths": [
      "/nix/store/5j5z7ajp2ygzkxxl8nlm4igjhiv74lgc-swift-5.8-lib/lib/swift/macosx",
      "/usr/lib/swift"
    ],
    "runtimeLibraryImportPaths": [
      "/nix/store/5j5z7ajp2ygzkxxl8nlm4igjhiv74lgc-swift-5.8-lib/lib/swift/macosx"
    ],
    "runtimeResourcePath": "/nix/store/5j5z7ajp2ygzkxxl8nlm4igjhiv74lgc-swift-5.8-lib/lib/swift"
  }
}
```

This looks perfectly fine and is exactly what I would expect. So the issue might be with whatever calls `TSCUtility/Triple.swift:getHostTriple()` provides an incorrect path (maybe to `true` or something like that), so `Process.popen` and `result.utf8Output().spm_chomp()` succeed, but with an empty output.
