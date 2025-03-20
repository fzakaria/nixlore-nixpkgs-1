From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] beetsPackages.alternatives: 0.13.0 -> 0.13.1
Date: Thu, 20 Mar 2025 00:07:46 +0000
Message-ID: <391408.patch.e1026b76acd7@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/e1026b76acd7be6aea34255fd4de42d6355cb160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geigerzaehler/beets-alternatives/compare/refs/tags/v0.13.0...v0.13.1

Changelog: https://github.com/geigerzaehler/beets-alternatives/blob/v0.13.1/CHANGELOG.md
(cherry picked from commit 2b3b74c58e51fd92161ef4a9416f7cb2897bab1e)
---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index bcd35f8de701..4df52d61d45c 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "beets-alternatives";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-i67Bzdh84TuVwcgwo5SgHFp1W04KF3VA6cbrFz82je0=";
+    hash = "sha256-+LvQC7hYtbJeWJiDEKtSFZaEtnuXZ+4mI75rrX9Sd64=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +38,12 @@ python3Packages.buildPythonApplication rec {
       writableTmpDirAsHomeHook
     ];
 
+  disabledTests = [
+    # ValueError: too many values to unpack (expected 2)
+    # https://github.com/geigerzaehler/beets-alternatives/issues/122
+    "test_embed_art"
+  ];
+
   meta = {
     description = "Beets plugin to manage external files";
     homepage = "https://github.com/geigerzaehler/beets-alternatives";
