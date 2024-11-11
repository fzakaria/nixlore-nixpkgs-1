From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-swift: init at 1.28.2
Date: Mon, 11 Nov 2024 14:01:46 +0000
Message-ID: <321607.rc1836719136@nixpkgs.nixlore.dev>
In-Reply-To: <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
References: <321607@nixpkgs.nixlore.dev> <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321607#discussion_r1836719136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = {
> +    description = "Protobuf plugin for generating Swift code";
> +    homepage = "https://github.com/apple/swift-protobuf";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ matteopacini ];
> +    mainProgram = "protoc-gen-swift";
> +    inherit (swift.meta) platforms badPlatforms;

Fails on x86_64-linux:

```
build flags: -j 64 -c release
warning: /homeless-shelter/.cache/org.swift.swiftpm is not accessible or not writable, disabling user-level cache features.
warning: 'source': failed loading cached manifest for 'source': Error Domain=NSCocoaErrorDomain Code=4 "The file doesn’t exist."
warning: 'source': failed closing cache: Error Domain=NSCocoaErrorDomain Code=4 "The file doesn’t exist."
error: 'source': Invalid manifest (compiled with: ["/nix/store/j3v5icz1gfdhfjdypjp2bv67z7ainx41-swift-wrapper-5.8/bin/swiftc", "-vfsoverlay", "/build/TemporaryDirectory.WlsfrS/vfs.yaml", "-L", "/nix/store/d3sljkjzlglcjmaml63c2d7x48bp6w7l-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/d3sljkjzlglcjmaml63c2d7x48bp6w7l-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-swift-version", "5", "-I", "/nix/store/d3sljkjzlglcjmaml63c2d7x48bp6w7l-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-package-description-version", "5.8.0", "/build/source/Package.swift", "-o", "/build/TemporaryDirectory.IMatg0/source-manifest"])
/build/TemporaryDirectory.IMatg0/source-manifest: error while loading shared libraries: libdispatch.so: cannot open shared object file: No such file or directory
error: builder for '/nix/store/mxn2ikd7g8wf6qy9z10cgnmz6l5zyvj0-protoc-gen-swift-1.28.2.drv' failed with exit code 1;
```
