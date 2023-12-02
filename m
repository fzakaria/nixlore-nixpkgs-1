From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell stack having build issue
Date: Sat, 02 Dec 2023 05:49:27 +0000
Message-ID: <271599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271599
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `system-ghc` (in ~/.stack/config.yaml) to...
- false:
  This causes `haskell-language-server` to freak out, saying ABIs don't match [log](https://gist.github.com/leana8959/cc58b416acec380e2bd17032f1cdfcaa#file-hls-error-message).
- true:
  This causes `stack run` to fail [log](https://gist.github.com/leana8959/cc58b416acec380e2bd17032f1cdfcaa#file-stack-run-failed).
  The program is killed with a `SIGKILL`.
  
### Steps To Reproduce
Steps to reproduce the behavior:
1. go to a project that uses `ghc-9.4.7` (feel free to use [my project](https://github.com/leana8959/AOC2023) to test, it's extremely simple at the moment and is proved to work with the toolchain obtained with `ghcup`.)
2. try to compile it with `stack`
3. try to use `hls`


### Expected behavior
`hls` should not crash, and `stack run` should work.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I already made sure that this version of `hls` is compatible with `ghc`.
Very interestingly, `stack run` fails, but if I use the path of the built binary to run it, it works fine.
Here's a excerpt of my `home.nix` that's Haskell related
```nix
    stack
    haskell.compiler.ghc947
    (haskell-language-server.override { supportedGhcVersions = [ "947" ]; })
    haskellPackages.hoogle
    haskellPackages.cabal-fmt
```

Might be related: 
https://github.com/haskell/haskell-language-server/issues/2984#issuecomment-1164570110

### Notify maintainers
@maralorn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271599
