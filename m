From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default `haskell-language-server`and `ghc` have different ABI
Date: Sat, 21 Sep 2024 15:55:22 +0000
Message-ID: <343531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343531
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On my NixOS system I install `haskell-language-server` and
`haskellPackages.ghcWithHoogle (ps: with ps; [ hmatrix mtl text vector cabal-install ])`
globally for simple non-project related tasks. This used to work fine. Howver, recently I started to get the following error:
```bash
$ haskell-language-server-wrapper --lsp
No 'hie.yaml' found. Try to discover the project type!
Run entered for haskell-language-server-wrapper(haskell-language-server-wrapper) Version 2.8.0.0 x86_64 ghc-9.6.5
Current directory: /home/user/tmp/haskell/test-flake-utils/test
Operating system: linux
Arguments: ["--lsp"]
Cradle directory: /home/user/tmp/haskell/test-flake-utils/test
Cradle type: Cabal

Tool versions found on the $PATH
cabal:          3.10.3.0
stack:          2.15.7
ghc:            9.6.5


Consulting the cradle to get project GHC version...
2024-09-21T15:41:14.301366Z | Debug | cabal exec -v0 -- ghc --print-libdir
2024-09-21T15:41:14.411197Z | Debug | cabal exec -v0 -- ghc -package-env=- -ignore-dot-ghci -e Control.Monad.join (Control.Monad.fmap System.IO.putStr System.Environment.getExecutablePath)
2024-09-21T15:41:14.468812Z | Debug | cabal --builddir=/home/user/.cache/hie-bios/dist-test-1179fa85be708bc79b1e1395e8cae7ec v2-exec --with-compiler /home/user/.cache/hie-bios/wrapper-b54f81dea4c0e6d1626911c526bc4e36 --with-hc-pkg /home/user/.cache/hie-bios/ghc-pkg-df0aec2c78281d86f2a8f372e5b2606e ghc -v0 -- --numeric-version
  Environment Variables
    HIE_BIOS_GHC: /nix/store/gaqwn2sv4n5vnkv3a30a9xrasyq7sfnq-ghc-9.6.5/lib/ghc-9.6.5/bin/ghc-9.6.5
    HIE_BIOS_GHC_ARGS: -B/nix/store/6nqwqn6pwb5rp4fyl6c25v9284h363g1-ghc-9.6.5-with-packages/lib/ghc-9.6.5/lib
Project GHC version: 9.6.5
haskell-language-server exe candidates: ["haskell-language-server-9.6.5","haskell-language-server"]
Launching haskell-language-server exe at:/run/current-system/sw/bin/haskell-language-server-9.6.5
2024-09-21T15:41:14.548165Z | Debug | cabal exec -v0 -- ghc --print-libdir
2024-09-21T15:41:14.653408Z | Debug | cabal exec -v0 -- ghc -package-env=- -ignore-dot-ghci -e Control.Monad.join (Control.Monad.fmap System.IO.putStr System.Environment.getExecutablePath)
2024-09-21T15:41:14.749184Z | Debug | cabal --builddir=/home/user/.cache/hie-bios/dist-test-1179fa85be708bc79b1e1395e8cae7ec v2-exec --with-compiler /home/user/.cache/hie-bios/wrapper-b54f81dea4c0e6d1626911c526bc4e36 --with-hc-pkg /home/user/.cache/hie-bios/ghc-pkg-df0aec2c78281d86f2a8f372e5b2606e ghc -v0 -- -v0 -package-env=- -ignore-dot-ghci -e Control.Monad.join (Control.Monad.fmap System.IO.putStr System.Environment.getExecutablePath)
  Environment Variables
    HIE_BIOS_GHC: /nix/store/gaqwn2sv4n5vnkv3a30a9xrasyq7sfnq-ghc-9.6.5/lib/ghc-9.6.5/bin/ghc-9.6.5
    HIE_BIOS_GHC_ARGS: -B/nix/store/6nqwqn6pwb5rp4fyl6c25v9284h363g1-ghc-9.6.5-with-packages/lib/ghc-9.6.5/lib
2024-09-21T15:41:14.795871Z | Debug | cabal exec -v0 -- ghc --print-libdir
2024-09-21T15:41:14.905425Z | Debug | cabal exec -v0 -- ghc -package-env=- -ignore-dot-ghci -e Control.Monad.join (Control.Monad.fmap System.IO.putStr System.Environment.getExecutablePath)
2024-09-21T15:41:14.964488Z | Debug | cabal --builddir=/home/user/.cache/hie-bios/dist-test-1179fa85be708bc79b1e1395e8cae7ec v2-exec --with-compiler /home/user/.cache/hie-bios/wrapper-b54f81dea4c0e6d1626911c526bc4e36 --with-hc-pkg /home/user/.cache/hie-bios/ghc-pkg-df0aec2c78281d86f2a8f372e5b2606e ghc -v0 -- --print-libdir
  Environment Variables
    HIE_BIOS_GHC: /nix/store/gaqwn2sv4n5vnkv3a30a9xrasyq7sfnq-ghc-9.6.5/lib/ghc-9.6.5/bin/ghc-9.6.5
    HIE_BIOS_GHC_ARGS: -B/nix/store/6nqwqn6pwb5rp4fyl6c25v9284h363g1-ghc-9.6.5-with-packages/lib/ghc-9.6.5/lib
GHC ABIs don't match!

Expected: Cabal-3.10.3.0:60baabdb009c53159cad76be26725f08 Cabal-syntax-3.10.3.0:f468cedfeb0e9f2cd52ae519b0ae4a54 array-0.5.6.0:b258b1ceb08c949c20b0bce7b0ea90f3 base-4.18.2.1:5e76e08f29d0c3588c27208e17fbe7ea binary-0.8.9.1:5fe0b4a3de384781c5dc1032dc02601e bytestring-0.11.5.3:40396badf7213e1a86242b6a09b805e6 containers-0.6.7:6df0ebc82028c73452fda4962112a6cf deepseq-1.4.8.1:4060565212c9942a1862089c5875adee directory-1.3.8.4:db4a22421f8d22e8d3f55c8debd84b48 exceptions-0.10.7:756d769aca4947fcc2f1a767b7b415e6 filepath-1.4.300.1:736a16c664129ed475a6ae1f3bb5833d ghc-9.6.5:f23b830a1bc36756a2e4819496e4cd5a ghc-bignum-1.3:57e6bfd386f81c60ba6aecaa93f2e778 ghc-boot-9.6.5:a255be35cd992c265aee6903e0be9db6 ghc-boot-th-9.6.5:c12b258abe3df9bbe567c189d16d2986 ghc-compact-0.1.0.0:f567616e89d6607eae662483e40292ad ghc-heap-9.6.5:487a6bcb2dbdc368782621035313f323 ghc-prim-0.10.0:cce933d7b92b1d456e4b5f787794abfc ghci-9.6.5:00303979259faef9d1e8382c70514e54 haskeline-0.8.2.1:623e1dcadb2f420a6a04f293ed1a4c21 hpc-0.6.2.0:35194ae300dfd2323332616f1f3517e4 integer-gmp-1.1:c2f1c75a8177e4e5167a9d9aef9be135 libiserv-9.6.5:18b79a06676fd08ea0afe5444bed4848 mtl-2.3.1:204a6e7e13f8feb89a9243aad0573a22 parsec-3.1.16.1:b89d7b90c99f12d58bbecdbce5ccc789 pretty-1.1.3.6:990ce4da0deb21a3db4ee5c912f16866 process-1.6.19.0:bb8ff62cb7610343fa3dc5588940fed3 rts-1.0.2:644bdf6b649a4408db1a937cc6e8878c stm-2.5.1.0:4e298e5d945565149dc7368e268974ea system-cxx-std-lib-1.0:00000000000000000000000000000000 template-haskell-2.20.0.0:81dbb91cfc4fe2455c4dbef73250b644 terminfo-0.4.1.6:baed98c12629c46c1b8c3b0ec0f651b8 text-2.0.2:6e300924c40132ba00575c1206613d0a time-1.12.2:51ba4852be4a34bfbdf21e898881b19c transformers-0.6.1.0:e6c8ae587e2a6391519475b4e0fb752e unix-2.8.4.0:ffd7a78c5eebf8cde5de02d7848dd03d xhtml-3000.2.2.1:4d0198f87056f4d32e59a25e608492bc
Got:      Cabal-3.10.3.0:60baabdb009c53159cad76be26725f08 42f1f59dd74a7b06e17211a22e6c0345 Cabal-syntax-3.10.3.0:f468cedfeb0e9f2cd52ae519b0ae4a54 9cfb7409209b04ceadf8e0349d730287 array-0.5.6.0:b258b1ceb08c949c20b0bce7b0ea90f3 base-4.18.2.1:5e76e08f29d0c3588c27208e17fbe7ea binary-0.8.9.1:5fe0b4a3de384781c5dc1032dc02601e bytestring-0.11.5.3:40396badf7213e1a86242b6a09b805e6 containers-0.6.7:6df0ebc82028c73452fda4962112a6cf deepseq-1.4.8.1:4060565212c9942a1862089c5875adee directory-1.3.8.4:db4a22421f8d22e8d3f55c8debd84b48 exceptions-0.10.7:756d769aca4947fcc2f1a767b7b415e6 filepath-1.4.300.1:736a16c664129ed475a6ae1f3bb5833d ghc-9.6.5:f23b830a1bc36756a2e4819496e4cd5a ghc-bignum-1.3:57e6bfd386f81c60ba6aecaa93f2e778 ghc-boot-9.6.5:a255be35cd992c265aee6903e0be9db6 ghc-boot-th-9.6.5:c12b258abe3df9bbe567c189d16d2986 ghc-compact-0.1.0.0:f567616e89d6607eae662483e40292ad ghc-heap-9.6.5:487a6bcb2dbdc368782621035313f323 ghc-prim-0.10.0:cce933d7b92b1d456e4b5f787794abfc ghci-9.6.5:00303979259faef9d1e8382c70514e54 haskeline-0.8.2.1:623e1dcadb2f420a6a04f293ed1a4c21 hpc-0.6.2.0:35194ae300dfd2323332616f1f3517e4 integer-gmp-1.1:c2f1c75a8177e4e5167a9d9aef9be135 libiserv-9.6.5:18b79a06676fd08ea0afe5444bed4848 mtl-2.3.1:204a6e7e13f8feb89a9243aad0573a22 parsec-3.1.16.1:b89d7b90c99f12d58bbecdbce5ccc789 pretty-1.1.3.6:990ce4da0deb21a3db4ee5c912f16866 process-1.6.19.0:bb8ff62cb7610343fa3dc5588940fed3 rts-1.0.2:644bdf6b649a4408db1a937cc6e8878c stm-2.5.1.0:4e298e5d945565149dc7368e268974ea system-cxx-std-lib-1.0:00000000000000000000000000000000 template-haskell-2.20.0.0:81dbb91cfc4fe2455c4dbef73250b644 terminfo-0.4.1.6:baed98c12629c46c1b8c3b0ec0f651b8 text-2.0.2:6e300924c40132ba00575c1206613d0a time-1.12.2:51ba4852be4a34bfbdf21e898881b19c transformers-0.6.1.0:e6c8ae587e2a6391519475b4e0fb752e unix-2.8.4.0:ffd7a78c5eebf8cde5de02d7848dd03d xhtml-3000.2.2.1:4d0198f87056f4d32e59a25e608492bc
Content-Length: 203

{"jsonrpc":"2.0", "method":"window/showMessage", "params": {"type": 1, "message": "Couldn't find a working/matching GHC installation. Visit https://nixos.org/manual/nixpkgs/unstable/#haskell-language-server to learn how to correctly install a matching hls for your ghc with nix."}}
```
Despite the fact that `ghc` and `haskell-language-server` both have the same version 9.6.5, they are not ABI compatible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install  `haskell-language-server` and
`haskellPackages.ghcWithHoogle (ps: with ps; [ hmatrix mtl text vector cabal-install ])` from the `nixos-24.05` channel.
2. run `haskell-language-server-wrapper --lsp`

### Expected behavior
The default `ghc` and `haskell-language-server` should be compatible.

### Notify maintainers

@maralorn  @eldritch-cookie @SamirTalwar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5197.944b2aea7f0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(beffa): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343531
