From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Wed, 22 May 2024 06:39:46 +0000
Message-ID: <313408.c2123985822@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#issuecomment-2123985822
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk @alejandrosame What do you two think of the following?

Can be checked with `nix eval -f <file> --raw`.

I simplified the sorting by doing it when I get the list of interpreters.
Getting the "cute" name and aliases are turned into functions that only need knowledge of the interpreter name.
```nix
let

  pkgs = import ./. {
    config = { };
    overlays = [ ];
  };
  lib = pkgs.lib;

  inherit (lib.attrsets) attrNames filterAttrs;
  inherit (lib.lists) naturalSort;
  inherit (lib.strings) concatStringsSep;

  isPythonInterpreter = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
  interpreters = naturalSort (
    builtins.filter isPythonInterpreter (builtins.attrNames pkgs.pythonInterpreters)
  );

  getCuteName =
    interpreter:
    let
      cuteName = {
        cpython = "CPython";
        pypy = "PyPy";
      };
      pythonInterpreter = pkgs.${interpreter};
    in
    "${cuteName.${pythonInterpreter.implementation}} ${pythonInterpreter.pythonVersion}";

  getAliases =
    interpreter:
    builtins.attrNames (
      filterAttrs (
        name: value:
        if isPythonInterpreter name then
          value.outPath == pkgs.${interpreter}.outPath && name != interpreter
        else
          false
      ) pkgs
    );

  result = builtins.map (interpreter: {
    inherit interpreter;
    cuteName = getCuteName interpreter;
    aliases = getAliases interpreter;
  }) interpreters;

  toMarkdown =
    data:
    concatStringsSep "" (
      map (interpreter: ''
        | ${interpreter.interpreter} | ${
          concatStringsSep ", " interpreter.aliases or [ ]
        } | ${interpreter.cuteName} |
      '') data
    );
in
''
  | Package | Aliases | Interpeter |
  |---------|---------|------------|
  ${toMarkdown result}
''
```
I get this markdown output
```
| Package | Aliases | Interpeter |
|---------|---------|------------|
| pypy27 | pypy, pypy2 | PyPy 2.7 |
| pypy39 | pypy3 | PyPy 3.9 |
| pypy310 |  | PyPy 3.10 |
| python27 | python, python2 | CPython 2.7 |
| python39 |  | CPython 3.9 |
| python310 |  | CPython 3.10 |
| python311 | python3 | CPython 3.11 |
| python312 |  | CPython 3.12 |
| python313 |  | CPython 3.13 |
```
Rendered

| Package | Aliases | Interpeter |
|---------|---------|------------|
| pypy27 | pypy, pypy2 | PyPy 2.7 |
| pypy39 | pypy3 | PyPy 3.9 |
| pypy310 |  | PyPy 3.10 |
| python27 | python, python2 | CPython 2.7 |
| python39 |  | CPython 3.9 |
| python310 |  | CPython 3.10 |
| python311 | python3 | CPython 3.11 |
| python312 |  | CPython 3.12 |
| python313 |  | CPython 3.13 |
