From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 03:27:33 +0000
Message-ID: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bulk update of python packages, that includes major version bumps.

### TODO
- [x] `pythonRuntimDepsCheckHook` (see #270457)
- [x] Recurse into `python312Packages`, stop recursing into `python310Packages`
- [x] Prune `SETUPTOOLS_SCM_PRETEND_VERSION`
- [x] Review and merge staging changes on the [project board](https://github.com/NixOS/nixpkgs/projects/39?query=is%3Aopen+sort%3Aupdated-desc)
- [x] Re-review changes and consider them for merge (ETA: 2023-12-02, 12:00+ UTC)
- [x] Run bulk updater (ETA: 2023-12-02, 21:00+ UTC)
- [x] Start evaluation

Once the evaluation has finished, jobs will start building and breakage can be reviewed over at https://hydra.nixos.org/jobset/nixpkgs/python-updates.

Additionally, a review report will appear at https://malob.github.io/nix-review-tools-reports.

### Known Issues:
- [x] meson-python on python312 depends on https://github.com/NixOS/nixpkgs/pull/268583
- [x] numpy 1.26.2 still uses distutils in its buildsystem, needs research which commits we need to backport
- [x] pytest-asyncio 0.22.0 breaks [bleak](https://gist.github.com/mweinelt/790dd633069cee7cda71e36924169df9), [aioesphomeapi](https://gist.github.com/mweinelt/fe629d072d1e947d3f69cd66fd920170) and a few other packages - reverted!

### Latest eval report

https://shells.darmstadt.ccc.de/~hexa/93.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271586
base-commit: a1cd7ca1463dc9dc0f26a0354d8bac5a3da7cc0a
