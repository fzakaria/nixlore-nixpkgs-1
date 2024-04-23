From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/71] cuda-modules: move cuda-redist-* scripts in-tree
Date: Tue, 23 Apr 2024 03:54:17 +0000
Message-ID: <306172.patch.e9fd1f048b8b@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/e9fd1f048b8ba56e42265904325189e032eae707
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/cuda.section.md      |     4 +
 pkgs/by-name/cu/cuda-redist-index/README.md   |    10 +-
 .../modules/data/default.nix                  |    47 -
 .../modules/data/indices/default.nix          |     6 -
 .../modules/data/indices/package-info.json    | 26310 --------------
 .../modules/data/indices/package-info.nix     |    17 -
 .../indices/sha256-and-relative-path.json     | 12413 -------
 .../data/indices/sha256-and-relative-path.nix |    28 -
 .../cu/cuda-redist-index/modules/default.nix  |     7 -
 .../modules/types/default.nix                 |   189 -
 .../types/feature/cuda-versions-in-lib.nix    |    21 -
 .../modules/types/feature/default.nix         |     7 -
 .../modules/types/feature/outputs.nix         |    63 -
 .../cu/cuda-redist-index/modules/utils.nix    |   163 -
 pkgs/by-name/cu/cuda-redist-index/package.nix |    46 +-
 pkgs/by-name/cu/cuda-redist-lib/README.md     |     4 +-
 .../cuda_redist_lib/__main__.py               |     7 +-
 .../cu/cuda-redist-lib/tensorrt/helper.sh     |    25 +-
 .../tensorrt/redistrib_10.3.0.json            |    55 +
 .../tensorrt/redistrib_10.4.0.json            |    55 +
 .../data/default.nix                          |    47 -
 .../data/indices/default.nix                  |     6 -
 .../data/indices/package-info.json            | 25086 --------------
 .../data/indices/package-info.nix             |    17 -
 .../indices/sha256-and-relative-path.json     | 12264 -------
 .../data/indices/sha256-and-relative-path.nix |    28 -
 .../cuda-redist-find-features/default.nix     |     7 -
 .../types/default.nix                         |   189 -
 .../types/feature/cuda-versions-in-lib.nix    |    21 -
 .../types/feature/default.nix                 |     7 -
 .../types/feature/outputs.nix                 |    57 -
 .../cuda-redist-find-features/utils.nix       |   163 -
 .../cuda/manifests/feature_12.4.0.json        |  1674 -
 .../cuda/manifests/redistrib_12.4.0.json      |  1205 -
 .../cutensor/manifests/feature_2.0.2.json     |    44 -
 .../cutensor/manifests/redistrib_2.0.2.json   |    35 -
 .../development/cuda-modules/data/default.nix |     4 +-
 pkgs/development/cuda-modules/default.nix     |     2 +-
 .../tensorrt/tensorrt/constraints.nix         |    22 +
 .../redist-index/data/default.nix             |    47 +
 .../redist-index/data/indices/default.nix     |     6 +
 .../data/indices/package-info.json            | 28643 ++++++++++++++++
 .../data/indices/package-info.nix             |    17 +
 .../indices/sha256-and-relative-path.json     | 13538 ++++++++
 .../data/indices/sha256-and-relative-path.nix |    28 +
 .../cuda-modules/redist-index/default.nix     |     7 +
 .../redist-index/types/default.nix            |   189 +
 .../types/feature/cuda-versions-in-lib.nix    |    21 +
 .../redist-index/types/feature/default.nix    |     7 +
 .../redist-index/types/feature/outputs.nix    |    57 +
 .../cuda-modules/redist-index/utils.nix       |   163 +
 51 files changed, 42916 insertions(+), 80162 deletions(-)
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/default.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/default.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.json
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/default.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/default.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/cuda-versions-in-lib.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/default.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/outputs.nix
 delete mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/utils.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
 create mode 100644 pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.2.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.2.json
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/default.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/indices/default.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/indices/package-info.json
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/indices/package-info.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json
 create mode 100644 pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/default.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/types/default.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/types/feature/cuda-versions-in-lib.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/types/feature/default.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix
 create mode 100644 pkgs/development/cuda-modules/redist-index/utils.nix

[nixlore: this patch is 3877013 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
diff --git a/pkgs/by-name/cu/cuda-redist-index/README.md b/pkgs/by-name/cu/cuda-redist-index/README.md
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/default.nix b/pkgs/by-name/cu/cuda-redist-index/modules/data/default.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/default.nix b/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/default.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.json b/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.json
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.nix b/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.json b/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.json
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.nix b/pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/default.nix b/pkgs/by-name/cu/cuda-redist-index/modules/default.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/types/default.nix b/pkgs/by-name/cu/cuda-redist-index/modules/types/default.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/cuda-versions-in-lib.nix b/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/cuda-versions-in-lib.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/default.nix b/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/default.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/outputs.nix b/pkgs/by-name/cu/cuda-redist-index/modules/types/feature/outputs.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/modules/utils.nix b/pkgs/by-name/cu/cuda-redist-index/modules/utils.nix
diff --git a/pkgs/by-name/cu/cuda-redist-index/package.nix b/pkgs/by-name/cu/cuda-redist-index/package.nix
diff --git a/pkgs/by-name/cu/cuda-redist-lib/README.md b/pkgs/by-name/cu/cuda-redist-lib/README.md
diff --git a/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py b/pkgs/by-name/cu/cuda-redist-lib/cuda_redist_lib/__main__.py
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/helper.sh
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.3.0.json
diff --git a/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json b/pkgs/by-name/cu/cuda-redist-lib/tensorrt/redistrib_10.4.0.json
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.json
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/package-info.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.json
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/data/indices/sha256-and-relative-path.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/cuda-versions-in-lib.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/default.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/types/feature/outputs.nix
diff --git a/pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix b/pkgs/development/cuda-modules/cuda-redist-find-features/utils.nix
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.2.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.2.json
diff --git a/pkgs/development/cuda-modules/data/default.nix b/pkgs/development/cuda-modules/data/default.nix
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
diff --git a/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/constraints.nix b/pkgs/development/cuda-modules/overrides/tensorrt/tensorrt/constraints.nix
diff --git a/pkgs/development/cuda-modules/redist-index/data/default.nix b/pkgs/development/cuda-modules/redist-index/data/default.nix
diff --git a/pkgs/development/cuda-modules/redist-index/data/indices/default.nix b/pkgs/development/cuda-modules/redist-index/data/indices/default.nix
diff --git a/pkgs/development/cuda-modules/redist-index/data/indices/package-info.json b/pkgs/development/cuda-modules/redist-index/data/indices/package-info.json
diff --git a/pkgs/development/cuda-modules/redist-index/data/indices/package-info.nix b/pkgs/development/cuda-modules/redist-index/data/indices/package-info.nix
diff --git a/pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json b/pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.json
diff --git a/pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.nix b/pkgs/development/cuda-modules/redist-index/data/indices/sha256-and-relative-path.nix
diff --git a/pkgs/development/cuda-modules/redist-index/default.nix b/pkgs/development/cuda-modules/redist-index/default.nix
diff --git a/pkgs/development/cuda-modules/redist-index/types/default.nix b/pkgs/development/cuda-modules/redist-index/types/default.nix
diff --git a/pkgs/development/cuda-modules/redist-index/types/feature/cuda-versions-in-lib.nix b/pkgs/development/cuda-modules/redist-index/types/feature/cuda-versions-in-lib.nix
diff --git a/pkgs/development/cuda-modules/redist-index/types/feature/default.nix b/pkgs/development/cuda-modules/redist-index/types/feature/default.nix
diff --git a/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix b/pkgs/development/cuda-modules/redist-index/types/feature/outputs.nix
diff --git a/pkgs/development/cuda-modules/redist-index/utils.nix b/pkgs/development/cuda-modules/redist-index/utils.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e9fd1f048b8ba56e42265904325189e032eae707.patch
