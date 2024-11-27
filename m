From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nodemon` has incorrect metadata
Date: Wed, 27 Nov 2024 12:53:04 +0000
Message-ID: <359570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359570
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nodemon` has incorrect metadata in its package file.
The description, homepage, and main program are all incorrect.

https://github.com/NixOS/nixpkgs/blob/2e10fbb/pkgs/by-name/no/nodemon/package.nix#L25-L31

Trying to `lib.getExe nodemon` returns `...-nodemon-3.1.7/bin/rtlcss`, which does not exist.
This also affects `nix run nixpkgs#nodemon`.
```nix
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> with pkgs; lib.getExe nodemon
"/nix/store/720jbclw0png99x2q2626zxlmqamawpi-nodemon-3.1.7/bin/rtlcss"
```
```sh
% nix run "nixpkgs#nodemon"
error: unable to execute '/nix/store/720jbclw0png99x2q2626zxlmqamawpi-nodemon-3.1.7/bin/rtlcss': No such file or directory
```
I wasn't sure how to label this. Would this be classified as a bug or as a regression?

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.dd78a15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mc1kqqv5wfkyb3f9vkjbvl3jflnyg5c1-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359570
