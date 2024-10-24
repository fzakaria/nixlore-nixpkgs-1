From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tesseract5: attribute overriding broken
Date: Thu, 24 Oct 2024 07:14:48 +0000
Message-ID: <350885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350885
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Overriding `tesseract5` using `overrideAttrs` currently does not work correctly. This is probably caused by `pkgs/applications/graphics/tesseract/wrapper.nix` and thus will likely also affect `tesseract3` and `tesseract4`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Override:
```
final: prev: {
  mytesseract = final.tesseract.overrideAttrs rec {
    version = "5.3.0";
    src = final.fetchFromGitHub {
      owner = "tesseract-ocr";
      repo = "tesseract";
      rev = version;
      sha256 = "sha256-Y+RZOnBCjS8XrWeFA4ExUxwsuWA0DndNtpIWjtRi1G8=";
    };
  };
}
```
2. Run `${mytesseract}/bin/tesseract --version`
3. Output:
```
tesseract 5.3.4
[...]
```

### Expected behavior
Output like this:
```
tesseract 5.3.0
[...]
```

### Notify maintainers

@erikarvstedt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-119-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350885
