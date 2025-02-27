From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] beets: fetch patch to fix IMBackend
Date: Thu, 27 Feb 2025 16:48:59 +0000
Message-ID: <385592.patch.5f8ae668ae2c@nixpkgs.nixlore.dev>
In-Reply-To: <385592@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592/commits/5f8ae668ae2cf9f3bfaac5d2fad441ef87a713a3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 989796bdbfdc..145055caf6e0 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -2,6 +2,7 @@
   lib,
   src,
   version,
+  fetchpatch,
   bashInteractive,
   diffPlugins,
   gobject-introspection,
@@ -79,7 +80,19 @@ python3Packages.buildPythonApplication {
   inherit src version;
   pyproject = true;
 
-  patches = extraPatches;
+  patches = [
+    (fetchpatch {
+      # Already on master. TODO: remove when updating to the next release
+      # Issue: https://github.com/beetbox/beets/issues/5527
+      # PR: https://github.com/beetbox/beets/pull/5650
+      name = "fix-im-backend";
+      url = "https://github.com/beetbox/beets/commit/1f938674015ee71431fe9bd97c2214f58473efd2.patch";
+      hash = "sha256-koCYeiUhk1ifo6CptOSu3p7Nz0FFUeiuArTknM/tpVQ=";
+      excludes = [
+        "docs/changelog.rst"
+      ];
+    })
+  ] ++ extraPatches;
 
   build-system = [
     python3Packages.poetry-core
