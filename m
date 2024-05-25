From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdfplumber: disable failing test
Date: Sat, 25 May 2024 22:48:29 +0000
Message-ID: <314703.patch.1ae12c8990dd@nixpkgs.nixlore.dev>
In-Reply-To: <314703@nixpkgs.nixlore.dev>
References: <314703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314703/commits/1ae12c8990dd5161ab1861f63c1d2efb5924aa77
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdfplumber/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pdfplumber/default.nix b/pkgs/development/python-modules/pdfplumber/default.nix
index 1a28900924d5..be98ae4796f5 100644
--- a/pkgs/development/python-modules/pdfplumber/default.nix
+++ b/pkgs/development/python-modules/pdfplumber/default.nix
@@ -59,6 +59,8 @@ buildPythonPackage rec {
   disabledTests = [
     # flaky
     "test__repr_png_"
+    # requires pydfium2
+    "test_issue_1089"
   ];
 
   disabledTestPaths = [
