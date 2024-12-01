From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: add github action to evaluate nixos options
Date: Sun, 01 Dec 2024 20:56:01 +0000
Message-ID: <360876.patch.f87784e12b62@nixpkgs.nixlore.dev>
In-Reply-To: <360876@nixpkgs.nixlore.dev>
References: <360876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360876/commits/f87784e12b62a9a0d6f495dcd905f9911e6e45f4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nixos-options.yml | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 .github/workflows/nixos-options.yml

diff --git a/.github/workflows/nixos-options.yml b/.github/workflows/nixos-options.yml
new file mode 100644
index 000000000000..d75adb50fd44
--- /dev/null
+++ b/.github/workflows/nixos-options.yml
@@ -0,0 +1,30 @@
+name: "Evaluate NixOS options"
+
+permissions:
+  contents: read
+
+on:
+  pull_request_target:
+    paths:
+      - 'nixos/**'
+
+jobs:
+  nixos:
+    name: nixos-options
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+        with:
+          # pull_request_target checks out the base branch by default
+          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
+        with:
+          # explicitly enable sandbox
+          extra_nix_config: sandbox = true
+      - name: Building NixOS options
+        run: |
+           nix-build ./nixos/release.nix \
+             -I ./. \
+             --option restrict-eval true \
+             --option allow-import-from-derivation false \
+             -A options
