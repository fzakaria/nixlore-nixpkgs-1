From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tinymist
Date: Mon, 18 Mar 2024 16:20:35 +0000
Message-ID: <296943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296943
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Tinymist [ˈtaɪni mɪst] is an integrated language service for Typst [taɪpst]. You can also call it "微霭" [wēi ǎi] in Chinese.

It contains:

+ an analyzing library for Typst, see tinymist-query.
+ a CLI for Typst, see tinymist. which provides a language server for Typst.
+ a VSCode extension for Typst, see Tinymist VSCode Extension.


```nix
{ lib, fetchFromGitHub, rustPlatform }:

rustPlatform.buildRustPackage rec {
  pname = "tinymist";
  version = "0.11.0";


  src = fetchFromGitHub {
    owner = "Myriad-Dreamin";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-NZm7bOK00IKfH+Mof1/cNdyRW4nsESBYXGfXG1RzgLs=";
    fetchSubmodules = true;
  };
 # https://github.com/Myriad-Dreamin/tinymist/issues/74
   postPatch = ''
    substituteInPlace Cargo.toml --replace 'vesrion' 'version'
   '';
  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "reflexo-0.4.2-rc8" = "sha256-wegPTSiYQ7oxqLgQqP4SHGBHPlDpo3hZmQ+shlVALjo=";
      "typst-0.11.0" = "sha256-UzZ0tbC6Dhn178GQDyLl70WTp3h5WdaBCsEKgLisZ2M=";
      "typst-assets-0.10.0" = "sha256-rfx9XLjAn+eDSGu99FxK19uohKge93PPN4VHQkSLZA8=";
    };
  };

  meta = with lib; {
    description = "Tinymist is an integrated language service for Typst";
    homepage = "https://github.com/Myriad-Dreamin/tinymist";
    license = licenses.asl20;
    maintainers = [];
  };
}


```

I got this far but i am having some trouble with this error:

```
error: failed to load source for dependency `typst-preview`
  22   │
  23   │ Caused by:
  24   │   Unable to update /build/source/external/typst-preview
  25   │
  26   │ Caused by:
  27   │   failed to read `/build/source/external/typst-preview/Cargo.toml`
  28   │
  29   │ Caused by:
  30   │   No such file or directory (os error 2)

```

**Metadata**

* homepage URL: "https://github.com/Myriad-Dreamin/tinymist"
* source URL: "https://github.com/Myriad-Dreamin/tinymist"
* license: asl20

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296943
