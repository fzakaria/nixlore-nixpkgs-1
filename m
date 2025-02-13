From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.docling: disable tests requiring network access
Date: Thu, 13 Feb 2025 03:33:27 +0000
Message-ID: <381639.patch.a40e2985e838@nixpkgs.nixlore.dev>
In-Reply-To: <381639@nixpkgs.nixlore.dev>
References: <381639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381639/commits/a40e2985e838f335014e0662ac3c971b41563cc0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 7dc476f7edf1..a0996e6f1636 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -138,6 +138,8 @@ buildPythonPackage rec {
     "test_convert_stream"
     "test_compare_legacy_output"
     "test_ocr_coverage_threshold"
+    # requires network access
+    "test_page_range"
   ];
 
   meta = {
