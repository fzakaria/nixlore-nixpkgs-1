From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.commitizen: Add library along with binary
Date: Wed, 24 Jul 2024 17:01:45 +0000
Message-ID: <329638.rc1690154226@nixpkgs.nixlore.dev>
In-Reply-To: <329638.rc1690149644@nixpkgs.nixlore.dev>
References: <329638@nixpkgs.nixlore.dev> <329638.rc1690149644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329638#discussion_r1690154226
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
> @@ -9,7 +9,7 @@
>  , testers
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

Same for nativeBuildInputs, propagatedBuildInputs, nativeCheckInputs.

Example:

```
propagatedBuildInputs = with python3.pkgs; [
  argcomplete
  charset-normalizer
  colorama
  decli
  importlib-metadata
  jinja2
  packaging
  pyyaml
  questionary
  termcolor
  tomlkit
];
```

should become for Python library:

```nix
{
  argcomplete,
  charset-normalizer,
  colorama,
  decli,
  importlib-metadata,
  jinja2,
  packaging,
  pyyaml,
  questionary,
  termcolor,
  tomlkit,
}:

propagatedBuildInputs = [
  argcomplete
  charset-normalizer
  colorama
  decli
  importlib-metadata
  jinja2
  packaging
  pyyaml
  questionary
  termcolor
  tomlkit
];
```

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function for example
