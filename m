From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU-cobol is not providing binaries
Date: Mon, 04 Nov 2024 13:31:59 +0000
Message-ID: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The gnu-cobol package is not providing the binaries it says it would. `cobc`, `cob-config` and `cobcrun` are not available. When trying to package a simple hello world cobol programm I dont get an error message but also no results directory.

### Steps To Reproduce
Steps to reproduce the behavior:
#### nix-shell
1. enter a nix shell with `nix-shell -p gnu-cobol`
2. use cobc binary
3. command not found

#### derivation
HelloWorld.cbl:
``` cobol
IDENTIFICATION DIVISION.
PROGRAM-ID.  HelloWorld.

PROCEDURE DIVISION.
    DISPLAY "Hello World!".
    STOP RUN.
```
default.nix
``` nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "hello-world-cobol";
  src = ./.;
  buildInputs = [ pkgs.gnu-cobol ];

  buildPhase = ''
    ${pkgs.gnu-cobol}/bin/cobc -x -free -o hello_world HelloWorld.cbl
  '';

  installPhase = ''
    mkdir -p $out/bin
    mv hello_world $out/bin/
  '';

  meta = {
    description = "Hello World Cobol program";
    license = pkgs.lib.licenses.mit;
    maintainers = with pkgs.stdenv.lib.maintainers; [ ];
  };
}
```### Expected behavior
I should get an executable HelloWorld binary

### Screenshots
![Bildschirmfoto vom 2024-11-04 14-24-37](https://github.com/user-attachments/assets/6f3668fe-e66e-4b19-82a8-87256ca3bcbf)

### Additional context
I need this for uni.

### Notify maintainers

@ericsagnes @lovesegfault @xworld21 @chadac

### Metadata

---
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.20241018.4a3f2d3`
  - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/3dkd7jjg354lylv9s5lm3387f4yfls7y-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353642
