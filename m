From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] focuswriter: add upstream patch to respect DICPATH
Date: Wed, 08 Jan 2025 11:07:24 +0000
Message-ID: <372098.patch.33da6b5f0453@nixpkgs.nixlore.dev>
In-Reply-To: <372098@nixpkgs.nixlore.dev>
References: <372098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372098/commits/33da6b5f04539088bb8c3c251e67d1be8eb0e58b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/focuswriter/default.nix             | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
index 1319120a1991..68860f8e6adc 100644
--- a/pkgs/applications/editors/focuswriter/default.nix
+++ b/pkgs/applications/editors/focuswriter/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   cmake,
   hunspell,
@@ -24,12 +25,28 @@ stdenv.mkDerivation rec {
     hash = "sha256-FFfNjjVwi0bE6oc8LYhXrCKd+nwRQrjWzK5P4DSIIgs=";
   };
 
+  patches = [
+    # Respect DICPATH when searching for available languages for spell checking
+    # Remove with the next release
+    (fetchpatch {
+      name = "focuswriter-respect-dicpath.patch";
+      url = "https://github.com/gottcode/focuswriter/commit/520a6a3858ab6a6f0ed264c27df83d93e6aa866e.patch";
+      hash = "sha256-dwyFDy4kyKF0Fdp0oC0NiAykASdKI0KD+zrCH7raTYI=";
+    })
+    (fetchpatch {
+      name = "focuswriter-respect-dicpath-windows.patch";
+      url = "https://github.com/gottcode/focuswriter/commit/2b0f9ac1effdb0ddb63532e7ce392f5ad041433d.patch";
+      hash = "sha256-iADIEH7VzSEqYjTyWCTitexCaePFmPDl/YHETfU+rpw=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
     qttools
     wrapQtAppsHook
   ];
+
   buildInputs = [
     hunspell
     qtbase
