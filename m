From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift target (x86_64-pc-linux-gnu) and compiled output (x86_64-unknown-linux-gnu) does not align
Date: Sat, 01 Jun 2024 15:35:50 +0000
Message-ID: <311565.c2143490081@nixpkgs.nixlore.dev>
In-Reply-To: <311565@nixpkgs.nixlore.dev>
References: <311565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311565#issuecomment-2143490081
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `swift.stdenv` seems to be the trick, as described in https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1734561750 (although he missed the `c` in `swiftc`):
```shell
nix-shell -E "with import <nixpkgs> {}; pkgs.mkShell.override { inherit (pkgs.swift) stdenv; } { buildInputs = [ swift swiftPackages.Foundation ]; }" --run "swiftc -" <<< 'import Foundation; print("hello")'
```
The `libdispatch.so` problem can also be worked around by adding `${swiftPackages.Dispatch}/lib` to `LD_LIBRARY_PATH`, because sometimes it is not trivial to add `import Foundation` to every Swift file:
```shellsession
$ nix-shell -E 'with import <nixpkgs> {}; pkgs.mkShell.override { inherit (pkgs.swift) stdenv; } { buildInputs = [ swift swiftpm ]; LD_LIBRARY_PATH = "${swiftPackages.Dispatch}/lib"; }'
$ swiftc - <<< 'print("Hello")'
$ ./main
Hello
```
