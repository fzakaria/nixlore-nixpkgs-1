From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/71] cuda-redist-index: init at 0.1.0
Date: Tue, 23 Apr 2024 03:54:16 +0000
Message-ID: <306172.patch.9685e799cfd3@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/9685e799cfd38c546ccf569e89737cd4d40fac8a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuda-redist-index/README.md   |    38 +
 pkgs/by-name/cu/cuda-redist-index/filter.jq   |    22 +
 .../modules/data/default.nix                  |    47 +
 .../modules/data/indices/default.nix          |     6 +
 .../modules/data/indices/package-info.json    | 26310 ++++++++++++++++
 .../modules/data/indices/package-info.nix     |    17 +
 .../indices/sha256-and-relative-path.json     | 12413 ++++++++
 .../data/indices/sha256-and-relative-path.nix |    28 +
 .../cu/cuda-redist-index/modules/default.nix  |     7 +
 .../modules/types/default.nix                 |   189 +
 .../types/feature/cuda-versions-in-lib.nix    |    21 +
 .../modules/types/feature/default.nix         |     7 +
 .../modules/types/feature/outputs.nix         |    63 +
 .../cu/cuda-redist-index/modules/utils.nix    |   163 +
 pkgs/by-name/cu/cuda-redist-index/package.nix |   141 +
 15 files changed, 39472 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/README.md
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/filter.jq
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/default.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/default.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.json
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/package-info.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.json
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/data/indices/sha256-and-relative-path.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/default.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/default.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/cuda-versions-in-lib.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/default.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/types/feature/outputs.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/modules/utils.nix
 create mode 100644 pkgs/by-name/cu/cuda-redist-index/package.nix

[nixlore: this patch is 1239631 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/cu/cuda-redist-index/README.md b/pkgs/by-name/cu/cuda-redist-index/README.md
diff --git a/pkgs/by-name/cu/cuda-redist-index/filter.jq b/pkgs/by-name/cu/cuda-redist-index/filter.jq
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/9685e799cfd38c546ccf569e89737cd4d40fac8a.patch
