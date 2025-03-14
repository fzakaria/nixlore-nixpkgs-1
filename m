From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: guileImportsCheck
Date: Fri, 14 Mar 2025 13:37:31 +0000
Message-ID: <389822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389822
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python has an extra step in `checkPhase`, `pythonImportsCheck` which accepts a list of Python import strings that will be imported by the Python interpreter. The code for this checks is in `pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh`

```bash
# shellcheck shell=bash

# Setup hook for checking whether Python imports succeed
echo "Sourcing python-imports-check-hook.sh"

pythonImportsCheckPhase() {
    echo "Executing pythonImportsCheckPhase"

    if [[ -n "${pythonImportsCheck[*]-}" ]]; then
        echo "Check whether the following modules can be imported: ${pythonImportsCheck[*]}"
        # shellcheck disable=SC2154
        pythonImportsCheckOutput="$out"
        if [[ -n "${python-}" ]]; then
            echo "Using python specific output \$python for imports check"
            pythonImportsCheckOutput=$python
        fi
        export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$PYTHONPATH"
        # Python modules and namespaces names are Python identifiers, which must not contain spaces.
        # See https://docs.python.org/3/reference/lexical_analysis.html
        # shellcheck disable=SC2048,SC2086
        (cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
    fi
}
```

I would like to implement/feel out the interest of a similar phase for Guile libraries. For example, a `guileImportsCheck`? The guile/scheme equivalent to python's `import` is `(use-modules (XXXX))`

This may require a `buildGuilePackage` or `buildGuileApplication` helper so that we do not pollute `stdenv.mkDerivation` options.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389822
