From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] We want to build the ISO image when we do an integration and release push to have it available on demand
Date: Mon, 05 Aug 2024 04:06:18 +0000
Message-ID: <332392.patch.ed4c058fe4ba@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/ed4c058fe4ba5538207709e9acc372d982a33df5
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-iso.yml | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 .github/workflows/xnodeos-build-iso.yml

diff --git a/.github/workflows/xnodeos-build-iso.yml b/.github/workflows/xnodeos-build-iso.yml
new file mode 100644
index 000000000000..c60830304a9d
--- /dev/null
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -0,0 +1,20 @@
+---
+
+on:
+  push:
+    branches:
+      - main
+      - dev
+
+jobs:
+  build:
+    name: Build XnodeOS ISO Image
+    runs-on: ubuntu-22.04
+    steps:
+      - name: Git checkout
+        uses: actions/checkout@v3
+      - name: Install Nix
+        uses: cachix/install-nix-action@v22
+        with:
+          nix_path: nixpkgs=channel:nixos-unstable
+      - run: make iso
