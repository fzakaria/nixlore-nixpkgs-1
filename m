From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] workflows/lib-tests: rename from eval-lib-tests
Date: Mon, 05 May 2025 20:02:26 +0000
Message-ID: <404466.patch.e90894103a9d@nixpkgs.nixlore.dev>
In-Reply-To: <404466@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466/commits/e90894103a9d811b90b3e5950e58d8adcaf19334
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are not really related to eval.yml.
---
 .github/workflows/eval-lib-tests.yml | 31 ----------------------------
 .github/workflows/lib-tests.yml      | 31 ++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 .github/workflows/eval-lib-tests.yml
 create mode 100644 .github/workflows/lib-tests.yml

diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
deleted file mode 100644
index 722371ac19a2..000000000000
--- a/.github/workflows/eval-lib-tests.yml
+++ /dev/null
@@ -1,31 +0,0 @@
-name: "Building Nixpkgs lib-tests"
-
-on:
-  pull_request_target:
-    paths:
-      - 'lib/**'
-      - 'maintainers/**'
-
-permissions: {}
-
-jobs:
-  get-merge-commit:
-    uses: ./.github/workflows/get-merge-commit.yml
-
-  nixpkgs-lib-tests:
-    name: nixpkgs-lib-tests
-    runs-on: ubuntu-24.04
-    needs: get-merge-commit
-    if: needs.get-merge-commit.outputs.mergedSha
-    steps:
-      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
-        with:
-          ref: ${{ needs.get-merge-commit.outputs.mergedSha }}
-
-      - uses: cachix/install-nix-action@526118121621777ccd86f79b04685a9319637641 # v31
-        with:
-          extra_nix_config: sandbox = true
-
-      - name: Building Nixpkgs lib-tests
-        run: |
-          nix-build --arg pkgs "(import ./ci/. {}).pkgs" ./lib/tests/release.nix
diff --git a/.github/workflows/lib-tests.yml b/.github/workflows/lib-tests.yml
new file mode 100644
index 000000000000..722371ac19a2
--- /dev/null
+++ b/.github/workflows/lib-tests.yml
@@ -0,0 +1,31 @@
+name: "Building Nixpkgs lib-tests"
+
+on:
+  pull_request_target:
+    paths:
+      - 'lib/**'
+      - 'maintainers/**'
+
+permissions: {}
+
+jobs:
+  get-merge-commit:
+    uses: ./.github/workflows/get-merge-commit.yml
+
+  nixpkgs-lib-tests:
+    name: nixpkgs-lib-tests
+    runs-on: ubuntu-24.04
+    needs: get-merge-commit
+    if: needs.get-merge-commit.outputs.mergedSha
+    steps:
+      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+        with:
+          ref: ${{ needs.get-merge-commit.outputs.mergedSha }}
+
+      - uses: cachix/install-nix-action@526118121621777ccd86f79b04685a9319637641 # v31
+        with:
+          extra_nix_config: sandbox = true
+
+      - name: Building Nixpkgs lib-tests
+        run: |
+          nix-build --arg pkgs "(import ./ci/. {}).pkgs" ./lib/tests/release.nix
