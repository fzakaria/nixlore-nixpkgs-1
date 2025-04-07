From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ci: add `check` workflow for ISSUE_FORMATTING
Date: Mon, 07 Apr 2025 20:45:25 +0000
Message-ID: <396914.patch.4c7d0223342a@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/4c7d0223342abb03352531d379591cec3b91934f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../workflows/check-issue-template-format.yml | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 .github/workflows/check-issue-template-format.yml

diff --git a/.github/workflows/check-issue-template-format.yml b/.github/workflows/check-issue-template-format.yml
new file mode 100644
index 000000000000..180c7915b148
--- /dev/null
+++ b/.github/workflows/check-issue-template-format.yml
@@ -0,0 +1,27 @@
+name: "Check ISSUE_TEMPLATE formatting"
+
+on:
+  pull_request_target:
+    paths:
+      - ".github/ISSUE_TEMPLATE/"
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
+        run: nix run nixpkgs#nodePackages.prettier -- --check .github/ISSUE_TEMPLATE/
