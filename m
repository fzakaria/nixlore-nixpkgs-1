From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Thu, 11 Jan 2024 19:48:54 +0000
Message-ID: <269015.c1887859025@nixpkgs.nixlore.dev>
In-Reply-To: <269015@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#issuecomment-1887859025
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar error for both failed packages:
```
error: builder for '/nix/store/91jlv5vxakkfsshlsdb091s7xli09q65-swift-format-5.8.drv' failed with exit code 1;
       last 10 log lines:
       >         defer { fclose(fp) }
       >                        ^
       > /build/swift-format-5.8-src/.build/checkouts/swift-tools-support-core/Sources/TSCBasic/FileSystem.swift:481:24: note: coalesce using '??' to provide a default when the optional value contains 'nil'
       >         defer { fclose(fp) }
       >                        ^
       >                           ?? <#default value#>
       > /build/swift-format-5.8-src/.build/checkouts/swift-tools-support-core/Sources/TSCBasic/FileSystem.swift:481:24: note: force-unwrap using '!' to abort execution if the optional value contains 'nil'
       >         defer { fclose(fp) }
       >                        ^
       >                          !
       For full logs, run 'nix log /nix/store/91jlv5vxakkfsshlsdb091s7xli09q65-swift-format-5.8.drv'.
error: builder for '/nix/store/w6c8ysbq039j51fkq9crzrd9rj5viwzs-sourcekit-lsp-5.8.drv' failed with exit code 1;
       last 10 log lines:
       >                           ?? <#default value#>
       > /build/sourcekit-lsp-5.8-src/.build/checkouts/swift-tools-support-core/Sources/TSCBasic/FileSystem.swift:458:24: note: force-unwrap using '!' to abort execution if the optional value contains 'nil'
       >         defer { fclose(fp) }
       >                        ^
       >                          !
       > [40/634] Compiling llvmSupport Path.cpp
       > [40/634] Compiling llvmSupport SourceMgr.cpp
       > [40/634] Compiling llvmSupport Signals.cpp
       > [40/634] Compiling llvmSupport Program.cpp
       > [40/634] Compiling llvmSupport Process.cpp
       For full logs, run 'nix log /nix/store/w6c8ysbq039j51fkq9crzrd9rj5viwzs-sourcekit-lsp-5.8.drv'.
error: 2 dependencies of derivation '/nix/store/b67sbs9c5zq3xp6fmd4lj49krs73ax1p-review-shell.drv' failed to build
```
