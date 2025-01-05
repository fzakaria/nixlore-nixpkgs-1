From: "Anhsirkz" <Anhsirkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-env not working as expected; might be broken?
Date: Sun, 05 Jan 2025 20:19:47 +0000
Message-ID: <371239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371239
X-GitHub-Login: Anhsirkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I Tried updating Freetube version v0.21.2 Beta To the newest version using `nix-env -u nixpkgs.freetube`.
This resulted in `warning: name collision in input Nix expressions, skipping '/nix/store/akjcpy88....`

### Steps to reproduce

`nix-env -iA nixpkgs.freetube` results in
`warning: name collision in input Nix expressions, skipping '/nix/store/akjcpy88....
[30 times] evaluation warning:[...]
replacing old 'freetube-0.21.2'
installing 'freetube-0.21.2'`

`which freetube` shows that the program should be installed in `~/.nix-profile/bin/freetube`
Another odd behaviour is that I cannot call nix from the default zsh shell, but only from the fish shell.
`nix-env -u` also answers with `[30 times] evaluation warning:[...]`

`nix-env -iA nixpkgs.st` results in the following error: `the user '_nixbld1' in the group 'nixbld' does not exist.`

Is my nix install broken of some sorts?
What is the cleanest way to get Nix back to a working state?
Thanks.

## Technical details

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371239
