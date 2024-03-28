From: "PedroHLC" <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 15:21:02 +0000
Message-ID: <299780.patch.ae5eab1bf17d@nixpkgs.nixlore.dev>
In-Reply-To: <299780@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780/commits/ae5eab1bf17d71ab2e7c467aa13ccd3811d73fff
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   317 +-
 .../compilers/elm/fetchElmDeps.nix            |    10 -
 .../development/compilers/elm/lib/default.nix |    43 +
 .../compilers/elm/lib/fetchElmDeps.nix        |    10 +
 .../compilers/elm/lib/makeDotElm.nix          |    41 +
 pkgs/development/compilers/elm/makeDotElm.nix |    35 -
 .../compilers/elm/packages/ansi-wl-pprint.nix |    17 -
 .../compilers/elm/packages/avh4-lib.nix       |    28 -
 .../compilers/elm/packages/bimap.nix          |    15 -
 .../compilers/elm/packages/elm-format-lib.nix |    30 -
 .../elm/packages/elm-format-markdown.nix      |    16 -
 .../elm/packages/elm-format-test-lib.nix      |    27 -
 .../compilers/elm/packages/elm-format.nix     |    41 -
 .../compilers/elm/packages/elm-instrument.nix |    44 -
 .../compilers/elm/packages/elm-json.nix       |    40 -
 .../compilers/elm/packages/elm-json.patch     |    43 -
 .../elm/packages/elm-json/default.nix         |    41 +
 .../packages/elm-json/use-system-ssl.patch    |    43 +
 .../elm-pages-fix-init-read-only.patch        |    39 -
 .../packages/elm-pages-fix-read-only.patch    |    39 -
 .../compilers/elm/packages/elm-test-rs.nix    |    31 -
 .../elm/packages/elm-test-rs/default.nix      |    31 +
 .../compilers/elm/packages/elm-test.nix       |    33 -
 .../elm/packages/elm-test/default.nix         |    33 +
 .../compilers/elm/packages/elm.nix            |    32 -
 .../compilers/elm/packages/elmi-to-json.nix   |    26 -
 .../elm/packages/generate-node-packages.sh    |    12 -
 .../elm/packages/ghc8_10/default.nix          |    54 +
 .../ghc8_10/elm-instrument/default.nix        |    44 +
 .../packages/ghc8_10/elmi-to-json/default.nix |    27 +
 .../elm/packages/ghc8_10/indents/default.nix  |    11 +
 .../compilers/elm/packages/ghc9_2/default.nix |    39 +
 .../packages/ghc9_2/elm-format/avh4-lib.nix   |    30 +
 .../ghc9_2/elm-format/elm-format-lib.nix      |    32 +
 .../ghc9_2/elm-format/elm-format-markdown.nix |    18 +
 .../ghc9_2/elm-format/elm-format-test-lib.nix |    29 +
 .../packages/ghc9_2/elm-format/elm-format.nix |    42 +
 .../ghc9_6/ansi-wl-pprint/default.nix         |    17 +
 .../compilers/elm/packages/ghc9_6/default.nix |    42 +
 .../elm/packages/ghc9_6/elm/default.nix       |    32 +
 .../compilers/elm/packages/indents.nix        |    11 -
 .../compilers/elm/packages/lamdera.nix        |    39 -
 .../elm/packages/lamdera/default.nix          |    40 +
 .../compilers/elm/packages/lib.nix            |    43 -
 .../elm/packages/node-composition.nix         |    17 -
 .../compilers/elm/packages/node-packages.json |    19 -
 .../compilers/elm/packages/node-packages.nix  | 19059 ----------------
 .../compilers/elm/packages/node/default.nix   |   139 +
 .../elm/packages/node/elm-pages/default.nix   |    28 +
 .../node/elm-pages/fix-init-read-only.patch   |    39 +
 .../node/elm-pages/fix-read-only.patch        |    39 +
 .../packages/node/generate-node-packages.sh   |    12 +
 .../elm/packages/node/node-composition.nix    |    17 +
 .../elm/packages/node/node-packages.json      |    19 +
 .../elm/packages/node/node-packages.nix       | 19059 ++++++++++++++++
 pkgs/development/compilers/elm/update.sh      |     4 +-
 56 files changed, 20084 insertions(+), 20034 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/fetchElmDeps.nix
 create mode 100644 pkgs/development/compilers/elm/lib/default.nix
 create mode 100644 pkgs/development/compilers/elm/lib/fetchElmDeps.nix
 create mode 100644 pkgs/development/compilers/elm/lib/makeDotElm.nix
 delete mode 100644 pkgs/development/compilers/elm/makeDotElm.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/ansi-wl-pprint.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/avh4-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/bimap.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-format-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-format-markdown.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-format-test-lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-format.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-instrument.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-json.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-json.patch
 create mode 100644 pkgs/development/compilers/elm/packages/elm-json/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-json/use-system-ssl.patch
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-pages-fix-read-only.patch
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-test-rs.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-test-rs/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-test.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-test/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elmi-to-json.nix
 delete mode 100755 pkgs/development/compilers/elm/packages/generate-node-packages.sh
 create mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/elmi-to-json/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_6/ansi-wl-pprint/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_6/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/ghc9_6/elm/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/indents.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/lamdera.nix
 create mode 100644 pkgs/development/compilers/elm/packages/lamdera/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/node-composition.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/node-packages.json
 delete mode 100644 pkgs/development/compilers/elm/packages/node-packages.nix
 create mode 100644 pkgs/development/compilers/elm/packages/node/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/node/elm-pages/fix-init-read-only.patch
 create mode 100644 pkgs/development/compilers/elm/packages/node/elm-pages/fix-read-only.patch
 create mode 100755 pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
 create mode 100644 pkgs/development/compilers/elm/packages/node/node-composition.nix
 create mode 100644 pkgs/development/compilers/elm/packages/node/node-packages.json
 create mode 100644 pkgs/development/compilers/elm/packages/node/node-packages.nix

[nixlore: this patch is 1577458 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
diff --git a/pkgs/development/compilers/elm/fetchElmDeps.nix b/pkgs/development/compilers/elm/fetchElmDeps.nix
diff --git a/pkgs/development/compilers/elm/lib/default.nix b/pkgs/development/compilers/elm/lib/default.nix
diff --git a/pkgs/development/compilers/elm/lib/fetchElmDeps.nix b/pkgs/development/compilers/elm/lib/fetchElmDeps.nix
diff --git a/pkgs/development/compilers/elm/lib/makeDotElm.nix b/pkgs/development/compilers/elm/lib/makeDotElm.nix
diff --git a/pkgs/development/compilers/elm/makeDotElm.nix b/pkgs/development/compilers/elm/makeDotElm.nix
diff --git a/pkgs/development/compilers/elm/packages/ansi-wl-pprint.nix b/pkgs/development/compilers/elm/packages/ansi-wl-pprint.nix
diff --git a/pkgs/development/compilers/elm/packages/avh4-lib.nix b/pkgs/development/compilers/elm/packages/avh4-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/bimap.nix b/pkgs/development/compilers/elm/packages/bimap.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/elm-format-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/elm-format-markdown.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/elm-format-test-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-instrument.nix b/pkgs/development/compilers/elm/packages/elm-instrument.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-json.nix b/pkgs/development/compilers/elm/packages/elm-json.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-json.patch b/pkgs/development/compilers/elm/packages/elm-json.patch
diff --git a/pkgs/development/compilers/elm/packages/elm-json/default.nix b/pkgs/development/compilers/elm/packages/elm-json/default.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-json/use-system-ssl.patch b/pkgs/development/compilers/elm/packages/elm-json/use-system-ssl.patch
diff --git a/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch b/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
diff --git a/pkgs/development/compilers/elm/packages/elm-pages-fix-read-only.patch b/pkgs/development/compilers/elm/packages/elm-pages-fix-read-only.patch
diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix b/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-test.nix b/pkgs/development/compilers/elm/packages/elm-test.nix
diff --git a/pkgs/development/compilers/elm/packages/elm-test/default.nix b/pkgs/development/compilers/elm/packages/elm-test/default.nix
diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
diff --git a/pkgs/development/compilers/elm/packages/elmi-to-json.nix b/pkgs/development/compilers/elm/packages/elmi-to-json.nix
diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/elm-instrument/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/elmi-to-json/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/elmi-to-json/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix b/pkgs/development/compilers/elm/packages/ghc8_10/indents/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/default.nix b/pkgs/development/compilers/elm/packages/ghc9_2/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/avh4-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-markdown.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/ansi-wl-pprint/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/ansi-wl-pprint/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/elm/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/elm/default.nix
diff --git a/pkgs/development/compilers/elm/packages/indents.nix b/pkgs/development/compilers/elm/packages/indents.nix
diff --git a/pkgs/development/compilers/elm/packages/lamdera.nix b/pkgs/development/compilers/elm/packages/lamdera.nix
diff --git a/pkgs/development/compilers/elm/packages/lamdera/default.nix b/pkgs/development/compilers/elm/packages/lamdera/default.nix
diff --git a/pkgs/development/compilers/elm/packages/lib.nix b/pkgs/development/compilers/elm/packages/lib.nix
diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/fix-init-read-only.patch b/pkgs/development/compilers/elm/packages/node/elm-pages/fix-init-read-only.patch
diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/fix-read-only.patch b/pkgs/development/compilers/elm/packages/node/elm-pages/fix-read-only.patch
diff --git a/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/node/node-composition.nix b/pkgs/development/compilers/elm/packages/node/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/ae5eab1bf17d71ab2e7c467aa13ccd3811d73fff.patch
