From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm repl: "elm: freeHaskellFunctionPtr: not for me, guv!"
Date: Wed, 27 Dec 2023 18:55:09 +0000
Message-ID: <277156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277156
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm on NixOS, using unstable channel.

Weird runtime error when running `elm repl` from `elmPackages.elm` (Elm version 0.19.1). A string is printed out in the beginning + every time a key is pressed:
```
elm: freeHaskellFunctionPtr: not for me, guv! 0x7fb9d66d5fe8
```
This error is very obscure, [googling it returns only 26 results](https://www.google.com/search?q=%22not+for+me%2C+guv%21%22), but most likely has to do with they way Elm was built with Haskell in the NixOS cache.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `elmPackages.elm`
2. Run `elm repl`
3. Observe `elm: freeHaskellFunctionPtr: not for me, guv! 0x7fb9d66d5fe8` every time you press a key

### Additional information

`elm-language-server` is wonky too; e.g. `Dict` from `elm/core` isn't always recognized properly in Spacemacs. I wonder if whatever bug affects `elm repl` affects other Elm packages too.

EDIT: Probably has nothing to do with the `elm repl` error above. I had `Dict.elm` missing from `~/.elm`, which is why LSP couldn't find it. I have removed `./elm-stuff` and `~/.elm`, then re-ran `elm make`, and now `Dict.elm` is there.

### Notify maintainers

@turbomack

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre562833.5f64a12a7289`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277156
