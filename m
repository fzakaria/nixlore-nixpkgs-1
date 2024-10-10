From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm does not enable `LLVM_ENABLE_ZSTD` for handling zstd compressed debug sections
Date: Thu, 10 Oct 2024 20:23:01 +0000
Message-ID: <347795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347795
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Rust program I've compiled with `-Clink-arg=-fuse-ld=mold -Clink-arg=-Wl,--compress-debug-sections=zstd` to keep debug information under control, and I then run `llvm-bolt` on it. However, I get this as a result:
```
austin@GANON:~/src/qq$ llvm-bolt ~/tmp/qq -instrument -o ~/tmp/qq.inst
BOLT-INFO: shared object or position-independent executable detected
error: failed to decompress '.debug_abbrev', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_aranges', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_frame', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_info', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_line', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_loc', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_ranges', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
error: failed to decompress '.debug_str', LLVM was not built with LLVM_ENABLE_ZSTD or did not find zstd at build time
BOLT-INFO: Target architecture: x86_64
BOLT-INFO: BOLT version: <unknown>
BOLT-INFO: first alloc address is 0x0
BOLT-INFO: creating new program header table at address 0x1800000, offset 0x1800000
...
```
This is because mold *itself* is linked with `zstd` as a dependency, so it can produce debug compressed sections from the input object files even if llvm itself doesn't support it. Bolt otherwise works fine, but this seems like a rather clear oversight.

Commit b69de56fac8c2b6f8fd27f2eca01dcda8e0a4221:
```
austin@GANON:~/src/qq$ nix flake metadata
Resolved URL:  git+file:///home/austin/src/qq
Locked URL:    git+file:///home/austin/src/qq?ref=c409e34ab72ebcd28a9c2bf67f53f87fc17a92c5&rev=c409e34ab72ebcd28a9c2bf67f53f87fc17a92c5
Path:          /nix/store/nb2ppkkn3qra2hckwyr3ggii6zlbd8nm-source
Revision:      c409e34ab72ebcd28a9c2bf67f53f87fc17a92c5
Revisions:     2
Last modified: 2024-10-10 15:19:52
Inputs:
├───flake-utils: github:numtide/flake-utils/c1dfcf08411b08f6b8615f7d8971a2bfa81d5e8a
│   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
├───nixpkgs: github:nixos/nixpkgs/b69de56fac8c2b6f8fd27f2eca01dcda8e0a4221
└───rust-overlay: github:oxalica/rust-overlay/94749eee5a2b351b6893d5bddb0a18f7f01251ac
    └───nixpkgs follows input 'nixpkgs'
```
In a twist of fate, the [rocm packages do turn this on](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20LLVM_ENABLE_ZSTD&type=code).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347795
