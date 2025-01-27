From: "DJE98" <DJE98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: label-studio
Date: Mon, 27 Jan 2025 13:02:39 +0000
Message-ID: <377299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377299
X-GitHub-Login: DJE98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

Label Studio is an open-source data labeling tool. It provides a simple and intuitive user interface for labeling data types such as audio, text, photos, videos, and time series, as well as exporting to several model formats. It can be used to prepare raw data or improve current training data in order to produce more accurate machine learning models.

### Upstream homepage

https://labelstud.io/

### Source URL

https://github.com/HumanSignal/label-studio

### License

Apache 2.0

### Platforms

x86_64-darwin

### Additional context

I tried to build the package on my own, but I had some problems.

# Poetry2Nix approach
## Code
```nix

{ pkgs ? import <nixpkgs> { }
, poetry2nix ? pkgs.callPackage ./poetry2nix { inherit pkgs; }
, ... }:

let
  name = "label-studio";
  rev = "df34d5511c3d52f6fe4d07acddc0a26e3a949916";
  hash = "sha256-nk52BqgWmtmzaHci3wuC65N6z3qQ14Zf8zbOjHUcq7k=";

  src = pkgs.fetchFromGitHub {
    inherit rev hash;

    owner = "HumanSignal";
    repo = name;
  };
in poetry2nix.mkPoetryApplication {
  inherit name src;

  pname = name;
  version = rev;
  projectDir = src;
}
```
```nix
{ pkgs ? import <nixpkgs> { }
, ... }:

let
  src = pkgs.fetchFromGitHub {
    owner = "nix-community";
    repo = "poetry2nix";
    rev = "2023.12.111047";
    sha256 = "sha256-QSGP2J73HQ4gF5yh+MnClv2KUKzcpTmikdmV8ULfq2E=";
  };
in import src { inherit pkgs; }
```
## Error
```
evaluation warning: `pythonForBuild` (from `python*`) has been renamed to `pythonOnBuildForHost`
evaluation warning: `pythonForBuild` (from `python*`) has been renamed to `pythonOnBuildForHost`
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/g3jyakqb3ipnr6gz5rw10fb17ckr2z00-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: pytest-runner has been removed as it uses deprecated features of setuptools and is deprecated by upstream
```
# Default Python approach
## Code
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.python312Packages.buildPythonApplication rec{
  pname = "label-studio";
  version = "1.15.0";

  src = pkgs.fetchPypi {
    inherit version;
    pname = "label_studio";
    sha256 =  "sha256-mIq7PIVA8Lzn6RPQHKXyLHDW6uB3XTtWHYTxV0tIU3c=";
  };
  format = "pyproject";
  nativeBuildInputs = with pkgs.python312Packages;[poetry-core
    lockfile
    lxml
    numpy
    openai
    ordered-set
    pandas
    psycopg2-binary
    pydantic
    python-dateutil
    python-json-logger
    pytz
    pyyaml
    redis
    requests
    rq
    rules
    sentry-sdk
    setuptools
    ujson
    urllib3
    xmljson
];
}
```
## Error
```
       last 25 log lines:
       >   - django-ranged-fileresponse not installed
       >   - django-rq not installed
       >   - django-storages not installed
       >   - django-user-agents not installed
       >   - djangorestframework not installed
       >   - drf-dynamic-fields not installed
       >   - drf-flex-fields not installed
       >   - drf-generators not installed
       >   - google-cloud-logging not installed
       >   - google-cloud-storage not installed
       >   - humansignal-drf-yasg not installed
       >   - label-studio-sdk not installed
       >   - launchdarkly-server-sdk not installed
       >   - ordered-set==4.0.2 not satisfied by version 4.1.0
       >   - psycopg2-binary==2.9.10 not satisfied by version 2.9.9
       >   - pyboxen not installed
       >   - python-json-logger==2.0.4 not satisfied by version 2.0.7
       >   - pytz<2023.0,>=2022.1 not satisfied by version 2024.2
       >   - redis<4.0,>=3.5 not satisfied by version 5.1.1
       >   - rq==1.10.1 not satisfied by version 1.16.2
       >   - rules==3.4 not satisfied by version 3.5
       >   - sentry-sdk>=2.16.0 not satisfied by version 1.45.0
       >   - setuptools>=75.4.0 not satisfied by version 75.1.1.post0
       >   - urllib3<2.0.0,>=1.26.18 not satisfied by version 2.2.3
       >   - wheel<=0.40.0,>=0.38.1 not satisfied by version 0.44.0
       For full logs, run 'nix log /nix/store/mjsq5jlq1pf0i1nl892kbk74im7ba2wj-label-studio-1.15.0.drv'.`
```
Some of the packages are not available in Nix

# Manually usage of poetry
## Code
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "label-studio";
  src = pkgs.fetchFromGitHub {
    owner = "HumanSignal";
    repo = "label-studio";
      rev = "df34d5511c3d52f6fe4d07acddc0a26e3a949916";
  sha256 = "sha256-nk52BqgWmtmzaHci3wuC65N6z3qQ14Zf8zbOjHUcq7k=";
  };

  buildInputs = [
    pkgs.python312
    pkgs.poetry
    pkgs.git
    pkgs.virtualenv
  ];

  buildPhase = ''
    poetry install --no-root
  '';

  installPhase = ''
    mkdir -p $out/bin
    poetry build
    cp -r dist/* $out/bin
  '';

  meta = with pkgs.lib; {
    description = "Label Studio: Multi-purpose data labeling tool";
    license = licenses.asl20;
    maintainers = with maintainers; [];
  };
}
```
## Error
```
error: builder for '/nix/store/1m6p9v9wfzy6x8r5k9cxk03cdxw41vka-label-studio.drv' failed with exit code 2;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7xgaca9arjgnkdc21h4hdav941pxawga-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Creating virtualenv label-studio-nj6DJBl3-py3.12 in /homeless-shelter/.cache/pypoetry/virtualenvs
       > usage: virtualenv [--version] [--with-traceback] [-v | -q] [--read-only-app-data] [--app-data APP_DATA] [--reset-app-data] [--upgrade-embed-wheels] [--discovery {builtin}] [-p py] [--try-first-with py_exe]
       >                   [--creator {builtin,cpython3-posix,venv}] [--seeder {app-data,pip}] [--no-seed] [--activators comma_sep_list] [--clear] [--no-vcs-ignore] [--system-site-packages] [--symlinks | --copies] [--no-download | --download]
       >                   [--extra-search-dir d [d ...]] [--pip version] [--setuptools version] [--wheel version] [--no-pip] [--no-setuptools] [--no-wheel] [--no-periodic-update] [--symlink-app-data] [--prompt prompt] [-h]
       >                   dest
       > virtualenv: error: argument dest: the destination . is not write-able at /
       For full logs, run 'nix log /nix/store/1m6p9v9wfzy6x8r5k9cxk03cdxw41vka-label-studio.drv'.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377299
