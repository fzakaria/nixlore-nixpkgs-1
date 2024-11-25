From: "manuelbb-upb" <manuelbb-upb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jupyterlab-server` fails with `doCheck = false` because of `pythonImportsCheck`
Date: Mon, 25 Nov 2024 18:50:49 +0000
Message-ID: <359075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359075
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When setting `doCheck = false;` via `overridePythonAttrs` some packages may fail to build because dependencies listed in 
`nativeCheckInputs` are then not available for `pythonImportsCheck`.
This happens, e.g., for `jupyterlab-server` which wants  `pytest-jupyter` for "jupyterlab_server.pytest_plugin".

## Steps To Reproduce
```
python = pkgs.python3.override {
  self = python;
  packageOverrides = fin: prev: {
    jupyterlab-server = prev.jupyterlab-server.overridePythonAttrs {
      doCheck = false;
    };
  }
};
```

## Expected behavior

No test error.

## Additional context

The attribute `nativeCheckInputs` is merged with build inputs only if `doCheck = true`.
Tests in `pythonImportsCheck` are separate from this, but there seems to be no special way to define 
dependencies for this phase.

## Notify maintainers

@GaetanLepage @natsukium

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359075
