From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maigret: limit platform support
Date: Wed, 22 May 2024 10:44:22 +0000
Message-ID: <313642.patch.edf3f09eb9c9@nixpkgs.nixlore.dev>
In-Reply-To: <313642@nixpkgs.nixlore.dev>
References: <313642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313642/commits/edf3f09eb9c9edb6172f2edaba2bd78ad98ab6d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/maigret/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/tools/security/maigret/default.nix b/pkgs/tools/security/maigret/default.nix
index a5d6e0c9a455..e99fc5f0b08d 100644
--- a/pkgs/tools/security/maigret/default.nix
+++ b/pkgs/tools/security/maigret/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   fetchpatch,
   python3,
@@ -70,8 +69,6 @@ python3.pkgs.buildPythonApplication rec {
     yarl
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   nativeCheckInputs = with python3.pkgs; [
     pytest-httpserver
     pytest-asyncio
@@ -96,11 +93,6 @@ python3.pkgs.buildPythonApplication rec {
       "test_pdf_report"
       "test_self_check_db_negative_enabled"
       "test_self_check_db_positive_enable"
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      # AsyncioProgressbarExecutor is slower on darwin than it should be,
-      # Upstream issue: https://github.com/soxoj/maigret/issues/679
-      "test_asyncio_progressbar_executor"
     ];
 
   pythonImportsCheck = [ "maigret" ];
@@ -111,5 +103,6 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/soxoj/maigret/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.linux;
   };
 }
