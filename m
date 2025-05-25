From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Sun, 25 May 2025 05:46:33 +0000
Message-ID: <410233.c2907626858@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2907626858
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*update 2:*

[pull request]: https://github.com/NixOS/nixpkgs/pull/410240#issuecomment-2907736158
[x]: https://nix.dev/manual/nix/2.24/command-ref/nix-shell#:~:text=override%20it%20by%20passing%20%2DI

[nix.dev-shell-include-path]: https://nix.dev/manual/nix/2.24/command-ref/nix-shell#opt-I:~:text=path.%20You%20can-,override%20it,-by%20passing%20%2DI "nix-shell - Nix Reference Manual"
[nixos-man-load-env]: https://nixos.org/manual/nixpkgs/unstable/#load-environment-from-.nix-expression "Nixpkgs Reference Manual"

* found how to explicitly specify the path with `-I/--include nixpkgs=<path>` to `nix-shell` via [nix.dev-shell-include-path] as linked at [nixos-man-load-env].
* submitted the test/reproduction report at the [pull request] itself.

commands to clone, & build package:
```bash
# Get the changes
: \
&& git remote --verbose add --track=cs50 pull240 https://github.com/amadejkastelic/nixpkgs.git \
&& git fetch pull240 \
&& git checkout cs50 \
&& :
```
```console
$ # Build & Test
$ nix-shell --include nixpkgs=. -p 'python3.with-packages (p: [p.cs50])'
$ <TESTING PHASE>
```
```bash
# Revert & Remove the changes
: \
&& git checkout - \
&& git branch --verbose --delete cs50 \
&& git remote --verbose remove pull240 \
&& :
```
-----
*update 1:*

referring this part of the manual: https://nixos.org/manual/nixpkgs/unstable/#ad-hoc-temporary-python-environment-with-nix-shell , but i don't know how to:
* pass expressions to `nix shell`,  or otherwise:
* call the specified path's attributes via `nix-shell`.

research

Helpful:
* https://github.com/NixOS/nixpkgs/blob/fec41e7e9eee2c67e3884203ec7d736a3db91f7b/pkgs/development/interpreters/python/with-packages.nix#L1

Failed:
* https://github.com/NixOS/nixpkgs/blob/fec41e7e9eee2c67e3884203ec7d736a3db91f7b/shell.nix#L12

----
hi!  how can i build this specific `python3Packages.cs50` ??

[pkgs-readme]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package "nixpkgs/pkgs/README.md at master · NixOS/nixpkgs"

i read this guide: [pkgs-readme], but the following instruction seems to be well suited for individual application packages, not a particular line from such collection of libs as the https://github.com/NixOS/nixpkgs/blob/fec41e7e9e/pkgs/top-level/python-packages.nix .

pkgs-readme guide exerpt:

https://github.com/NixOS/nixpkgs/blob/fec41e7e9eee2c67e3884203ec7d736a3db91f7b/pkgs/README.md?plain=1#L120-L124

failed trials

meanwhile, i am trying with following commands:
```
$ nix shell --expr './#python3.withPackages(p: p.cs50)'
$ nix-shell -p './#python3.withPackages(p: p.cs50)'
$ nix-build -A python3.withPackages[ pkgs/development/python-modules/cs50 ]
$ nix-shell -p 'python3.withPackages(p: p.cs50)'

```
```console
$ nix shell --expr './#python3.withPackages(p: p.cs50)'
error: syntax error, unexpected '.'
       at «string»:1:1:
            1| ./#python3.withPackages(p: p.cs50)
             | ^
[ble: exit 1]


$ nix-shell -p './#python3.withPackages(p: p.cs50)'
error: syntax error, unexpected '.'
       at «string»:1:107:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (./#python3.withPackages(p: p.cs50)) ]; } ""
             |                                                                                                           ^
[ble: exit 1]

$ nix-build -A python3.withPackages[ pkgs/development/python-modules/cs50 ]
error: path '/.../nixpkgs/]' does not exist

$ nix-shell -p 'python3.withPackages(p: p.cs50)'
  ...
       error: attribute 'cs50' missing
  ...
        Did you mean one of cson or csvw?
[ble: exit 1]

```
