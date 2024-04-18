From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Add `pythonImportsCheckRecursive`
Date: Thu, 18 Apr 2024 19:23:19 +0000
Message-ID: <305128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305128
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonImportsCheck` is great for kick-the-tires testing, and especially for finding missing dependencies. However, it has some downsides:

  1. You must know a-priori the modules you want to import.
  2. If the number of modules is high, it's noisy and annoying to list them all.
  3. If the set of modules in a dependency changes, you must manually maintain this list.

Some times we may care that a very specific module imports, but I'd guess that much of the time all we care about is that *all* of a package's modules import cleanly. Surely there are edge cases where this isn't correct, but I'd guess it's the case for many packages.

To this end, I'd like to get feedback on the idea of adding something like `pythonImportsCheckRecursive` where the list of modules provided is not only imported, but all of their submodules are also imported.

I prototyped this with the following:

```python
import importlib, os.path, pkgutil;
    
def import_recursive(module_str):
  print("importing", module_str)
  module = importlib.import_module(module_str)
  if os.path.isfile(module.__file__) and os.path.basename(module.__file__) == "__init__.py":
    pkgpath = os.path.dirname(module.__file__)
    for submodule in pkgutil.iter_modules([pkgpath]):
      import_recursive(module_str + "." + submodule.name)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305128
