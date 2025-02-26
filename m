From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] beetsPackages.alternatives: 0.13.1 -> 0.13.2
Date: Wed, 26 Feb 2025 15:30:49 +0000
Message-ID: <385277.patch.fdf10c7f6dd2@nixpkgs.nixlore.dev>
In-Reply-To: <385277@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277/commits/fdf10c7f6dd20ef867f16f277cfe8f2714cdb34e
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geigerzaehler/beets-alternatives/compare/refs/tags/v0.13.1...v0.13.2

Changelog: https://github.com/geigerzaehler/beets-alternatives/blob/v0.13.2/CHANGELOG.md
---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index 4df52d61d45c..27b7011c3109 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "beets-alternatives";
-  version = "0.13.1";
+  version = "0.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-+LvQC7hYtbJeWJiDEKtSFZaEtnuXZ+4mI75rrX9Sd64=";
+    hash = "sha256-OoQsP+QVIOnSA4oy1a8JJ3VeCUS+GR8sPPOysvmRMqI=";
   };
 
   nativeBuildInputs = [
@@ -32,18 +32,13 @@ python3Packages.buildPythonApplication rec {
       pytestCheckHook
       pytest-cov-stub
       mock
+      pillow
       typeguard
     ]
     ++ [
       writableTmpDirAsHomeHook
     ];
 
-  disabledTests = [
-    # ValueError: too many values to unpack (expected 2)
-    # https://github.com/geigerzaehler/beets-alternatives/issues/122
-    "test_embed_art"
-  ];
-
   meta = {
     description = "Beets plugin to manage external files";
     homepage = "https://github.com/geigerzaehler/beets-alternatives";
