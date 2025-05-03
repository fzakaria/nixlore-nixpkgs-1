From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ibm-watson: fix build
Date: Sat, 03 May 2025 17:38:55 +0000
Message-ID: <403972.patch.d9bcc50a0434@nixpkgs.nixlore.dev>
In-Reply-To: <403972@nixpkgs.nixlore.dev>
References: <403972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403972/commits/d9bcc50a0434a795c8655c84511ef0783654e4aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibm-watson/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/ibm-watson/default.nix b/pkgs/development/python-modules/ibm-watson/default.nix
index 182fb24cc2d9..dce3970acb19 100644
--- a/pkgs/development/python-modules/ibm-watson/default.nix
+++ b/pkgs/development/python-modules/ibm-watson/default.nix
@@ -44,6 +44,12 @@ buildPythonPackage rec {
     responses
   ];
 
+  # FileNotFoundError: [Errno 2] No such file or directory: './auth.json'
+  disabledTestPaths = [
+    "test/integration/test_assistant_v2.py"
+    "test/integration/test_natural_language_understanding_v1.py"
+  ];
+
   pythonImportsCheck = [ "ibm_watson" ];
 
   meta = with lib; {
