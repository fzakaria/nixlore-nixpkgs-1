From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qcs-sdk-python: 0.21.12 -> 0.21.18
Date: Mon, 21 Apr 2025 17:54:13 +0000
Message-ID: <400585.patch.f0adba20a0be@nixpkgs.nixlore.dev>
In-Reply-To: <400585@nixpkgs.nixlore.dev>
References: <400585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400585/commits/f0adba20a0be50463dadf71a5e4f4b62c73b71ab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/qcs-sdk-rust/compare/refs/tags/python/v0.21.12...refs/tags/python/v0.21.18

Changelog: https://github.com/rigetti/qcs-sdk-rust/blob/python/v0.21.18/crates/python/CHANGELOG.md
---
 .../development/python-modules/qcs-sdk-python/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-sdk-python/default.nix b/pkgs/development/python-modules/qcs-sdk-python/default.nix
index 1dba755dab02..ba6a6a2a397e 100644
--- a/pkgs/development/python-modules/qcs-sdk-python/default.nix
+++ b/pkgs/development/python-modules/qcs-sdk-python/default.nix
@@ -18,19 +18,19 @@
 
 buildPythonPackage rec {
   pname = "qcs-sdk-python";
-  version = "0.21.12";
+  version = "0.21.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-sdk-rust";
     tag = "python/v${version}";
-    hash = "sha256-5tabdxMvYW0g2k48MTAm15+o/OI7yFyL19xirUBN7D4=";
+    hash = "sha256-uN9SQnQR5y4gyJeQI5H04hT1OL1ZQBwCdz8GkNMMTLY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-YOBI0q7OsjFhoQUO2K4Q3CprcxHgJbTmg+klXj41p0o=";
+    hash = "sha256-PqQMG8RKF8Koz796AeoG/X9SeL1TruwOVPqwfKuq984=";
   };
 
   buildAndTestSubdir = "crates/python";
@@ -71,6 +71,8 @@ buildPythonPackage rec {
     "test_get_report"
     "test_get_version_info"
     "test_list_quantum_processors_timeout"
+    "test_quilc_tracing"
+    "test_qvm_tracing"
   ];
 
   meta = {
