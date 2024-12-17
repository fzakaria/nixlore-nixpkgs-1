From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: sed -i 's/--replace /--replace-fail /g'
Date: Tue, 17 Dec 2024 21:04:48 +0000
Message-ID: <356120.c2549627014@nixpkgs.nixlore.dev>
In-Reply-To: <356120@nixpkgs.nixlore.dev>
References: <356120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356120#issuecomment-2549627014
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 269fdda927b464efc5441c509d581ead6e18dcf6 `llvmPackages: sed -i 's/--replace /--replace-fail /g'` broke `clang_19` build in `staging` on `x86_64-linux` as:

```
$ nix build --no-link -f. clang_19
...
-- Installing: /nix/store/1l960hr653g85260iy49bs1vx32kndpi-clang-19.1.5/bin/hmaptool
'/nix/store/1l960hr653g85260iy49bs1vx32kndpi-clang-19.1.5/bin/cpp' -> '/nix/store/1l960hr653g85260iy49bs1vx32kndpi-clan
g-19.1.5/bin/clang'
substituteStream() in derivation clang-19.1.5: ERROR: pattern \$\{_IMPORT_PREFIX\}/lib/libclang. doesn't match anything
 in file '/nix/store/2b1vk96rbzibqcyjj3s6yvbqknxy6c50-clang-19.1.5-dev/lib/cmake/clang/ClangTargets-release.cmake'
```
