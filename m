From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cuda-modules: wip refactor to allow user overrides; better separation of data and construction with modules
Date: Wed, 20 Dec 2023 04:17:44 +0000
Message-ID: <275560.patch.458c8245d48b@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560/commits/458c8245d48bdb5beafaa0f75ab6e299594dffff
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/extension.nix           |  102 --
 pkgs/development/cuda-modules/cuda/fixups.nix |  174 ++
 .../cuda/manifests/feature_11.4.4.json        | 1212 ------------
 .../cuda/manifests/feature_11.5.2.json        | 1224 -------------
 .../cuda/manifests/feature_11.6.2.json        | 1224 -------------
 .../cuda/manifests/feature_11.7.1.json        | 1244 -------------
 .../cuda/manifests/feature_11.8.0.json        | 1540 ----------------
 .../cuda/manifests/feature_12.0.1.json        | 1622 -----------------
 .../cuda/manifests/feature_12.1.1.json        | 1622 -----------------
 .../cuda/manifests/feature_12.2.2.json        | 1600 ----------------
 .../cuda/manifests/feature_12.3.0.json        | 1316 -------------
 .../cuda/manifests/redistrib_11.4.4.json      |  862 ---------
 .../cuda/manifests/redistrib_11.5.2.json      |  873 ---------
 .../cuda/manifests/redistrib_11.6.2.json      |  873 ---------
 .../cuda/manifests/redistrib_11.7.1.json      |  885 ---------
 .../cuda/manifests/redistrib_11.8.0.json      | 1074 -----------
 .../cuda/manifests/redistrib_12.0.1.json      | 1127 ------------
 .../cuda/manifests/redistrib_12.1.1.json      | 1127 ------------
 .../cuda/manifests/redistrib_12.2.2.json      | 1151 ------------
 .../cuda/manifests/redistrib_12.3.0.json      |  971 ----------
 .../cuda-modules/cuda/meta-fixup.nix          |   19 +
 .../cuda-modules/cuda/overrides.nix           |  129 --
 pkgs/development/cuda-modules/cudnn/fixup.nix |    6 +-
 .../cuda-modules/cudnn/releases.nix           |  262 ---
 pkgs/development/cuda-modules/cudnn/shims.nix |   22 +-
 .../generic-builders/manifest.nix             |   11 +-
 .../generic-builders/multiplex.nix            |   71 +-
 .../cuda-modules/modules/cuda/default.nix     |   49 +-
 .../cuda/manifests/feature_11.4.4.json        | 1212 ++++++++++++
 .../cuda/manifests/feature_11.5.2.json        | 1224 +++++++++++++
 .../cuda/manifests/feature_11.6.2.json        | 1224 +++++++++++++
 .../cuda/manifests/feature_11.7.1.json        | 1244 +++++++++++++
 .../cuda/manifests/feature_11.8.0.json        | 1540 ++++++++++++++++
 .../cuda/manifests/feature_12.0.1.json        | 1622 +++++++++++++++++
 .../cuda/manifests/feature_12.1.1.json        | 1622 +++++++++++++++++
 .../cuda/manifests/feature_12.2.2.json        | 1600 ++++++++++++++++
 .../cuda/manifests/feature_12.3.0.json        | 1316 +++++++++++++
 .../cuda/manifests/redistrib_11.4.4.json      |  862 +++++++++
 .../cuda/manifests/redistrib_11.5.2.json      |  873 +++++++++
 .../cuda/manifests/redistrib_11.6.2.json      |  873 +++++++++
 .../cuda/manifests/redistrib_11.7.1.json      |  885 +++++++++
 .../cuda/manifests/redistrib_11.8.0.json      | 1074 +++++++++++
 .../cuda/manifests/redistrib_12.0.1.json      | 1127 ++++++++++++
 .../cuda/manifests/redistrib_12.1.1.json      | 1127 ++++++++++++
 .../cuda/manifests/redistrib_12.2.2.json      | 1151 ++++++++++++
 .../cuda/manifests/redistrib_12.3.0.json      |  971 ++++++++++
 .../cuda-modules/modules/cudnn/default.nix    |    1 +
 .../cuda-modules/modules/cudnn/releases.nix   |  260 +++
 .../generic/manifests/feature/manifest.nix    |    2 +-
 .../generic/manifests/redistrib/manifest.nix  |    2 +-
 .../cuda-modules/setup-hooks/default.nix      |   70 +
 .../cuda-modules/setup-hooks/extension.nix    |   69 -
 pkgs/top-level/cuda-packages.nix              |  200 +-
 53 files changed, 22327 insertions(+), 22216 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda/extension.nix
 create mode 100644 pkgs/development/cuda-modules/cuda/fixups.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/meta-fixup.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/overrides.nix
 delete mode 100644 pkgs/development/cuda-modules/cudnn/releases.nix
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.4.4.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.5.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.6.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.7.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.8.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.0.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.1.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.2.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.3.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.4.4.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.5.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.6.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.7.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.8.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.0.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.1.1.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.2.2.json
 create mode 100644 pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.3.0.json
 create mode 100644 pkgs/development/cuda-modules/modules/cudnn/releases.nix
 create mode 100644 pkgs/development/cuda-modules/setup-hooks/default.nix
 delete mode 100644 pkgs/development/cuda-modules/setup-hooks/extension.nix

[nixlore: this patch is 1458083 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda/fixups.nix b/pkgs/development/cuda-modules/cuda/fixups.nix
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.8.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.0.json
diff --git a/pkgs/development/cuda-modules/cuda/meta-fixup.nix b/pkgs/development/cuda-modules/cuda/meta-fixup.nix
diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
diff --git a/pkgs/development/cuda-modules/cudnn/shims.nix b/pkgs/development/cuda-modules/cudnn/shims.nix
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
diff --git a/pkgs/development/cuda-modules/modules/cuda/default.nix b/pkgs/development/cuda-modules/modules/cuda/default.nix
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.4.4.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.4.4.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.5.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.5.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.6.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.6.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.7.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.7.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.8.0.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_11.8.0.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.0.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.0.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.1.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.1.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.2.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.2.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.3.0.json b/pkgs/development/cuda-modules/modules/cuda/manifests/feature_12.3.0.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.4.4.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.5.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.6.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.7.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.7.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.8.0.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_11.8.0.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.0.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.1.1.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.2.2.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.2.2.json
diff --git a/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.3.0.json b/pkgs/development/cuda-modules/modules/cuda/manifests/redistrib_12.3.0.json
diff --git a/pkgs/development/cuda-modules/modules/cudnn/default.nix b/pkgs/development/cuda-modules/modules/cudnn/default.nix
diff --git a/pkgs/development/cuda-modules/modules/cudnn/releases.nix b/pkgs/development/cuda-modules/modules/cudnn/releases.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
diff --git a/pkgs/development/cuda-modules/setup-hooks/default.nix b/pkgs/development/cuda-modules/setup-hooks/default.nix
diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/458c8245d48bdb5beafaa0f75ab6e299594dffff.patch
