From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ci: add workflow for checking CI files formatting
Date: Mon, 07 Apr 2025 20:45:23 +0000
Message-ID: <396914.patch.24d77943c1cf@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/24d77943c1cf2851aad7e99fc05b913b14a78f71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-ci-format.yml | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 .github/workflows/check-ci-format.yml

diff --git a/.github/workflows/check-ci-format.yml b/.github/workflows/check-ci-format.yml
new file mode 100644
index 000000000000..f0f2a0e964d8
--- /dev/null
+++ b/.github/workflows/check-ci-format.yml
@@ -0,0 +1,27 @@
+name: "Check CI workflows formatting"
+
+on:
+  pull_request_target:
+    paths:
+      - ".github/workflows/"
+
+permissions: {}
+
+jobs:
+  nixos:
+    name: prettier-check
+    runs-on: ubuntu-24.04
+    steps:
+      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+        with:
+          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+          # Only these directories to perform the check
+          sparse-checkout: |
+            .github
+
+      - uses: cachix/install-nix-action@d1ca217b388ee87b2507a9a93bf01368bde7cec2 # v31
+        with:
+          extra_nix_config: sandbox = true
+
+      - name: Check that the documentation is properly formatted
+        run: nix run nixpkgs#nodePackages.prettier -- --check .github/workflows/
