From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] beetsPackages.alternatives: modernize
Date: Thu, 20 Mar 2025 00:07:45 +0000
Message-ID: <391408.patch.970f7b907930@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/970f7b907930c9b46e12e0d9134829d2a833af9c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3060e1468dbeafeb46f0455ea9ae9de4faee925)
---
 .../audio/beets/plugins/alternatives.nix      | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index d2520fcaca63..bcd35f8de701 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   beets,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -13,28 +14,34 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-i67Bzdh84TuVwcgwo5SgHFp1W04KF3VA6cbrFz82je0=";
+    tag = "v${version}";
+    hash = "sha256-i67Bzdh84TuVwcgwo5SgHFp1W04KF3VA6cbrFz82je0=";
   };
 
   nativeBuildInputs = [
     beets
-    python3Packages.poetry-core
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-cov
-    mock
-    typeguard
+  dependencies = [
+    python3Packages.poetry-core
   ];
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+      pytest-cov-stub
+      mock
+      typeguard
+    ]
+    ++ [
+      writableTmpDirAsHomeHook
+    ];
 
   meta = {
     description = "Beets plugin to manage external files";
     homepage = "https://github.com/geigerzaehler/beets-alternatives";
+    changelog = "https://github.com/geigerzaehler/beets-alternatives/blob/v${version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       aszlig
       lovesegfault
