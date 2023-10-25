From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] poetry2nix: drop
Date: Wed, 25 Oct 2023 09:29:52 +0000
Message-ID: <263308.patch.b6958acdab93@nixpkgs.nixlore.dev>
In-Reply-To: <263308@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308/commits/b6958acdab93bca8453b208a3fdf093737519b3a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The in-tree version has been broken for a while, so now is probably a good time to rip off the band-aid.
---
 .github/CODEOWNERS                            |     1 -
 .../tools/poetry2nix/poetry2nix/README.md     |     6 -
 .../poetry2nix/poetry2nix/bin/poetry2nix      |   157 -
 .../tools/poetry2nix/poetry2nix/cli.nix       |    49 -
 .../tools/poetry2nix/poetry2nix/default.nix   |   531 -
 .../tools/poetry2nix/poetry2nix/editable.nix  |    55 -
 .../poetry2nix/poetry2nix/extensions.json     |    15 -
 .../poetry2nix/poetry2nix/fetch-from-pypi.sh  |    24 -
 .../poetry2nix/fetch_from_legacy.py           |   134 -
 .../poetry2nix/poetry2nix/hooks/default.nix   |   132 -
 .../poetry2nix/poetry2nix/hooks/fixup-hook.sh |    20 -
 .../poetry2nix/hooks/pip-build-hook.sh        |    42 -
 .../hooks/pyproject-without-special-deps.py   |    54 -
 .../hooks/python-requires-patch-hook.py       |    79 -
 .../hooks/python-requires-patch-hook.sh       |     7 -
 .../hooks/remove-special-dependencies.sh      |    23 -
 .../poetry2nix/hooks/wheel-unpack-hook.sh     |    18 -
 .../poetry2nix/known-build-systems.json       |    12 -
 .../tools/poetry2nix/poetry2nix/lib.nix       |   250 -
 .../poetry2nix/poetry2nix/mk-poetry-dep.nix   |   220 -
 .../poetry2nix/overrides/build-systems.json   | 19992 ----------------
 .../poetry2nix/overrides/default.nix          |  3026 ---
 .../poetry2nix/overrides/shapely-rewrite.py   |    46 -
 .../tools/poetry2nix/poetry2nix/pep425.nix    |   133 -
 .../tools/poetry2nix/poetry2nix/pep508.nix    |   258 -
 .../poetry2nix/pkgs/poetry/default.nix        |    82 -
 .../poetry2nix/pkgs/poetry/poetry.lock        |  1906 --
 .../poetry2nix/pkgs/poetry/pyproject.toml     |   198 -
 .../poetry2nix/pkgs/poetry/src.json           |     8 -
 .../tools/poetry2nix/poetry2nix/plugins.nix   |    70 -
 .../tools/poetry2nix/poetry2nix/semver.nix    |    87 -
 .../poetry2nix/poetry2nix/shell-scripts.nix   |    43 -
 pkgs/development/tools/poetry2nix/update      |    32 -
 pkgs/top-level/aliases.nix                    |     1 +
 pkgs/top-level/all-packages.nix               |     4 -
 35 files changed, 1 insertion(+), 27714 deletions(-)
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/README.md
 delete mode 100755 pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/cli.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/default.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/editable.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/extensions.json
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/fetch-from-pypi.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/fixup-hook.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/pip-build-hook.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/pyproject-without-special-deps.py
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/remove-special-dependencies.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/hooks/wheel-unpack-hook.sh
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/overrides/shapely-rewrite.py
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/plugins.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/semver.nix
 delete mode 100644 pkgs/development/tools/poetry2nix/poetry2nix/shell-scripts.nix
 delete mode 100755 pkgs/development/tools/poetry2nix/update

[nixlore: this patch is 663803 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/README.md b/pkgs/development/tools/poetry2nix/poetry2nix/README.md
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix b/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/cli.nix b/pkgs/development/tools/poetry2nix/poetry2nix/cli.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/editable.nix b/pkgs/development/tools/poetry2nix/poetry2nix/editable.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/extensions.json b/pkgs/development/tools/poetry2nix/poetry2nix/extensions.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/fetch-from-pypi.sh b/pkgs/development/tools/poetry2nix/poetry2nix/fetch-from-pypi.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py b/pkgs/development/tools/poetry2nix/poetry2nix/fetch_from_legacy.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/fixup-hook.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/fixup-hook.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pip-build-hook.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pip-build-hook.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pyproject-without-special-deps.py b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/pyproject-without-special-deps.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/python-requires-patch-hook.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/remove-special-dependencies.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/remove-special-dependencies.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/hooks/wheel-unpack-hook.sh b/pkgs/development/tools/poetry2nix/poetry2nix/hooks/wheel-unpack-hook.sh
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/known-build-systems.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix b/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/shapely-rewrite.py b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/shapely-rewrite.py
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pep425.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/src.json
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/plugins.nix b/pkgs/development/tools/poetry2nix/poetry2nix/plugins.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/semver.nix b/pkgs/development/tools/poetry2nix/poetry2nix/semver.nix
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/shell-scripts.nix b/pkgs/development/tools/poetry2nix/poetry2nix/shell-scripts.nix
diff --git a/pkgs/development/tools/poetry2nix/update b/pkgs/development/tools/poetry2nix/update
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b6958acdab93bca8453b208a3fdf093737519b3a.patch
