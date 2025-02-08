From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pdftext
Date: Sat, 08 Feb 2025 12:02:25 +0000
Message-ID: <380331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380331
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

Text extraction like [PyMuPDF](https://github.com/pymupdf/PyMuPDF), but without the AGPL license.  PDFText extracts plain text or structured blocks and lines.  It's built on [pypdfium2](https://github.com/pypdfium2-team/pypdfium2) and Apache licensed.

### Upstream homepage

https://pypi.org/project/pdftext/

### Source URL

https://github.com/VikParuchuri/pdftext

### License

Apache License 2.0

### Platforms

x86_64-linux

### Additional context

[click](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/click/default.nix) and [pypdfium2](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/pypdfium2/default.nix) need to be on specific versions, which I tried to apply by adding overlays, without success:

```nix
{
  lib,
  python313,
  fetchFromGitHub,

  packageOverrides ? self: super: { },
}:

let
  defaultOverrides = [
    (self: super: {
      pypdfium2 = super.pypdfium2.overridePythonAttrs (oldAttrs: rec {
        version = "4.30.0";
        src = fetchFromGitHub {
          owner = "pypdfium2-team";
          repo = "pypdfium2";
          tag = version;
          hash = "sha256-zr17BsXtQkCZ9eQwke2AiqY84rox5ZOJ/mJTHdinjxw=";
        };
      });

      click = super.click.overridePythonAttrs (oldAttrs: rec {
        version = "8.1.8";
        src = fetchFromGitHub {
          owner = "pallets";
          repo = "click";
          tag = version;
          hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
        };
      });
    })
  ];

  python = python313.override {
    self = python;
    packageOverrides = lib.composeManyExtensions (defaultOverrides ++ [ packageOverrides ]);
  };
in

python.pkgs.buildPythonApplication rec {
  pname = "pdftext";
  version = "0.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "VikParuchuri";
    repo = "pdftext";
    rev = "v${version}";
    hash = "sha256-J3S8vOA4hzVVS3XYZXkeBdn9RIDo/rtZLqlzmt4hkHA=";
  };

  build-system = [
    python.pkgs.poetry-core
  ];

  dependencies = with python.pkgs; [
    click
    pydantic
    pydantic-settings
    pypdfium2
  ];

  pythonImportsCheck = [
    "pdftext"
  ];

  meta = {
    description = "Extract structured text from pdfs quickly";
    homepage = "https://github.com/VikParuchuri/pdftext";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "pdftext";
  };
}
```

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380331
