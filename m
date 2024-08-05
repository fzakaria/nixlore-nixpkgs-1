From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] Ensure flakes are properly formatted and obey flake-checker rules
Date: Mon, 05 Aug 2024 04:06:16 +0000
Message-ID: <332392.patch.347624fe99c5@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/347624fe99c59344b52b4a2f92b2b6e59a8db914
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nix-checks.yml | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 .github/workflows/nix-checks.yml

diff --git a/.github/workflows/nix-checks.yml b/.github/workflows/nix-checks.yml
new file mode 100644
index 000000000000..1b288f6cb5f3
--- /dev/null
+++ b/.github/workflows/nix-checks.yml
@@ -0,0 +1,23 @@
+---
+
+on:
+  pull_request:
+  push:
+    branches:
+      - main
+      - dev
+
+jobs:
+  build:
+    name: Build Nix targets
+    runs-on: ubuntu-24.04
+    steps:
+      - name: Git checkout
+        uses: actions/checkout@v3
+      - name: Install Nix
+        uses: cachix/install-nix-action@v22
+      - name: Check Nix flake inputs
+        uses: DeterminateSystems/flake-checker-action@v5
+        with:
+          ignore-missing-flake-lock: false
+          fail-mode: true
