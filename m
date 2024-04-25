From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: mkdocs-bibtex
Date: Thu, 25 Apr 2024 15:59:06 +0000
Message-ID: <306812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306812
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A plugin for citation management using bibtex.

I've made an attempt to package this, like so:

```
{ lib
, buildPythonPackage
, fetchPypi
, mkdocs
, pybtex
, pypandoc
, requests
, validators
, setuptools
, setuptools-scm
}:

buildPythonPackage rec {
  pname = "mkdocs-bibtex";
  version = "2.15.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-mqy5jpRMSOPyG3bj1ndIkK57zsNH9IoyPbx6fGOn+m0=";
  };

  nativeBuildInputs = [ setuptools setuptools-scm ];
  build-system = [ setuptools-scm ];
  dependencies = [
    mkdocs
    pybtex
    pypandoc
    requests
    validators
    setuptools
  ];

  doCheck = false;
}
```

The build completes for this derivation, and the output looks mostly fine to me, except that the propagated build inputs files in `nix-support` is almost empty, which I don't understand given the above `dependencies` list. When I use the derivation in a python environment, it does not seem to get linked into site-packages, which I also do not understand. Probably these are user errors based on misunderstanding the python infra. Please advise :)

EDIT:
I have found a solution for both issues.

- Apparently I should use `propagatedBuildInputs` instead of `dependencies` for nix stable. I mistakenly looked at the manual for unstable nixpkgs.
- I build the package with stable.python311 whereas I tried to use it in an env using unstable.python311. This results in the package being filtered out silently.

**Metadata**

* homepage URL: https://github.com/shyamd/mkdocs-bibtex
* source URL: https://github.com/shyamd/mkdocs-bibtex
* license: https://github.com/shyamd/mkdocs-bibtex/blob/main/LICENSE
* platforms: unix

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306812
