From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pdftext
Date: Tue, 06 May 2025 21:28:49 +0000
Message-ID: <380331.c2856049523@nixpkgs.nixlore.dev>
In-Reply-To: <380331@nixpkgs.nixlore.dev>
References: <380331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380331#issuecomment-2856049523
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something working:

```nix
{
  lib,
  python,
  fetchFromGitHub,
}:

python.pkgs.buildPythonApplication rec {
  pname = "pdftext";
  version = "0.6.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "VikParuchuri";
    repo = "pdftext";
    rev = "v${version}";
    hash = "sha256-mmxNrjEXQ5J5aZkn0+iXAamNBnu1RWdqLe5MjJGwkp0=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace 'pypdfium2 = "=4.30.0"' 'pypdfium2 = "^4.30.0"'
  '';

  build-system = [
    python.pkgs.poetry-core
  ];

  dependencies = with python.pkgs; [
    click
    numpy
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

What I don't like is using `postPatch` to replace dependency versions. However, the project's `pyproject.toml` is very restrictive. `pypdfium2` is in nixpkgs since version 4.30.1, but `pdftext` requires 4.30.0. I have not been able to write a nix package for this version. How are situations like this usually handled? I imagine `postPatch` is only used as a last resort.

Btw: Using `postPatch` I was able to write packages for `marker-pdf` and its last missing dependency [`surya-ocr`](https://github.com/VikParuchuri/surya). I would be more than happy to open PRs for these packages, but I am unsure about the usage of `postPatch`.
