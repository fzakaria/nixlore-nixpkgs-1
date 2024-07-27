From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 17:40:18 +0000
Message-ID: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It seems it's impossible to pass argument that contains space with makeBinaryWrapper. With makeShellWrapper it's possible with `--add-flags '"a b"'`. But makeBinaryWrapper splits it as two arguments `"a` and `b"`.

User `@gerg-l:matrix.org` on matrix proposed to add `--add-flag` to bypass split by space on `--add-flags`.
I'm guessing it might be @Gerg-L?

### Steps To Reproduce

I've made a derivation for testing:

default.nix
```nix
{ stdenv, writeTextFile, makeBinaryWrapper  }:

stdenv.mkDerivation {
  name = "example";

  src = writeTextFile {
    name = "example.c";
    text = ''
      #include <stdio.h>

      int main(int argc, const char const * argv[])
      {
        for (int i = 0; i < argc; i += 1) {
          puts(argv[i]);
        }
      }
    '';
  };
  dontUnpack = true;

  nativeBuildInputs = [ makeBinaryWrapper ];

  buildPhase = ''
    gcc $src -o example
  '';

  installPhase = ''
    install -D example -t $out/bin/
    wrapProgram $out/bin/example --add-flags '"a b"'
  '';

}
```
shell.nix
```nix
with import <nixpkgs> {};

let
  example = pkgs.callPackage ./default.nix {};

in
pkgs.mkShell {
  packages = [ example ];
}
```
Run with `nix-shell --run example`.

### Expected behaviour

It should be possible to add/append spaces as arguments to wrapped program.

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330471
