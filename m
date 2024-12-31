From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-rasdaemon-exporter: normalize metric names
Date: Tue, 31 Dec 2024 00:00:57 +0000
Message-ID: <369522.patch.3173cdc408f5@nixpkgs.nixlore.dev>
In-Reply-To: <369522@nixpkgs.nixlore.dev>
References: <369522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369522/commits/3173cdc408f535a780a74fa04d569a5de7c32b5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 009423e25932bd31c481e73321732507d6bc42f4)
---
 .../pr/prometheus-rasdaemon-exporter/package.nix   | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
index 97349f5a1086..f4d00872c8fe 100644
--- a/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication {
@@ -16,6 +17,19 @@ python3Packages.buildPythonApplication {
     hash = "sha256-O0Zzog+5jDixFRGbqmjPYi6JDpHbxpU4hKfsqTnexS8=";
   };
 
+  patches = [
+    # Normalization of metric names
+    # https://github.com/sanecz/prometheus-rasdaemon-exporter/pull/1
+    (fetchpatch2 {
+      url = "https://github.com/sanecz/prometheus-rasdaemon-exporter/commit/46d379ba205c2340a0b266bf3cd48ec88ce025d0.patch";
+      hash = "sha256-kqo1Tjn51M1FzArS4K0ylQ2/rFDOAiZU3OUt/oBhGhM=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/sanecz/prometheus-rasdaemon-exporter/commit/c9ab08e8918497edb8f1ab0f933fa270cb7860a8.patch";
+      hash = "sha256-QtjzXuxPG7e+cgUDVbAVNY4VyBp3W5+vQDAvFJ9t92I=";
+    })
+  ];
+
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
