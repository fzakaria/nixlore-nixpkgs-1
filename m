From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] When dev and main are updated, we need to release kexec resources, so build them.
Date: Mon, 05 Aug 2024 04:07:02 +0000
Message-ID: <332392.patch.1dd286d23c83@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/1dd286d23c8309b3f989732f20210dee337f5686
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-kexec.yml | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 .github/workflows/xnodeos-build-kexec.yml

diff --git a/.github/workflows/xnodeos-build-kexec.yml b/.github/workflows/xnodeos-build-kexec.yml
new file mode 100644
index 000000000000..d62362eac0ca
--- /dev/null
+++ b/.github/workflows/xnodeos-build-kexec.yml
@@ -0,0 +1,26 @@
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
+    name: Build XnodeOS kexec Image and Support Files
+    runs-on: ubuntu-22.04
+    steps:
+      - name: Git checkout
+        uses: actions/checkout@v3
+      - name: Install Nix
+        uses: cachix/install-nix-action@v22
+        with:
+          nix_path: nixpkgs=channel:nixos-unstable
+      - name: Build XnodeOS kexec Image
+        run: make kexec
+      - name: Archive kexec Archive as Build Artifact
+        uses: actions/upload-artifact@v4
+        with:
+          name: xnodeos-kexec-system-x86_64-linux.tar.xz
+          path: result/tarball/nixos-system-x86_64-linux.tar.xz
