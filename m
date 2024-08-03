From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PyGlossary A tool for converting dictionary files aka glossaries.
Date: Sat, 03 Aug 2024 16:21:03 +0000
Message-ID: <330450.c2266935858@nixpkgs.nixlore.dev>
In-Reply-To: <330450@nixpkgs.nixlore.dev>
References: <330450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330450#issuecomment-2266935858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May require patching?
```
AttributeError: module 'inspect' has no attribute 'getargspec'. Did you mean: 'getargs'?
```

```nix
{
  lib,
  python3Packages,
  fetchFromGitHub,
  gobject-introspection,
  gtk3,
  wrapGAppsHook
}:

python3Packages.buildPythonPackage rec {
  pname = "pyglossary";
  version = "4.7.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ilius";
    repo = "pyglossary";
    rev = "refs/tags/${version}";
    hash = "sha256-ogyd9ZCPsEJR0eZk4m6Ar6HLauWTrJ6epcaobc88vpY=";
  };

  build-system = [ python3Packages.setuptools ];

  postPatch = ''
    # remove legacy install script that causes write error
    substituteInPlace setup.py \
      --replace-fail '"install": my_install,' ' '
  '';

  dependencies = with python3Packages; [
    lxml
    beautifulsoup4
    pyicu
    pygobject3
    pymorphy2
  ];

  builInputs = [ gtk3 ];

  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook
  ];

  pythonImportsCheck = [ "pyglossary" ];

  nativeCheckInputs = [
    python3Packages.unittestCheckHook
  ];

  preCheck = ''
    export HOME=$(mktemp -d)
  '';

  meta = {
    description = "Converts dictionary files aka glossaries";
    homepage = "https://github.com/ilius/pyglossary";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ sigmanificient ];
  };
}
```
