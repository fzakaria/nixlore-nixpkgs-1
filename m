From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation stdenv regression: folder named `doc` removes itself from $out. Breaking change or unintenionally?
Date: Thu, 01 Aug 2024 07:38:59 +0000
Message-ID: <331472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331472
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If the source of mkderivation contains a folder `doc` in the top-level directory

`$src/doc` this now gets removed.

### Steps To Reproduce
1.

create a source which has folder `doc` in it
```sh
test
├── build.nix
└── doc
    └── file

```
2.
```nix
# build.nix
let
  nixpkgs = import <nixpkgs> {};
in
  pkgs.stdenv.mkDerivation {
    name = "example";
    src = ./.;
    buildPhase = ''
      cp -r . $out
      ls -la $out
      # -> Prints doc
      # -> This likely removed in one of the following stdenv phases, I didn't yet debug.
    '';
  }
  ```
### Expected behavior
A clear and concise description of what you expected to happen.

I didn't expect the hooks to remove the folder. As this didn't happen with versions of nixpkgs 7 days ago.

### Notify maintainers

Not sure who is in charge, probably

@Ericson2314 ?
@Qyriad  ?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331472
