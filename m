From: "CharredLee" <gcc2hq@virginia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix formatting issue
Date: Sat, 19 Apr 2025 22:44:02 +0000
Message-ID: <400191.patch.8b975eba5110@nixpkgs.nixlore.dev>
In-Reply-To: <400191@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191/commits/8b975eba51109a5bcfc60e35e77d720de883356e
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgi/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
index 2e99f5a59275..d8e23d7acf21 100644
--- a/pkgs/development/python-modules/xgi/default.nix
+++ b/pkgs/development/python-modules/xgi/default.nix
@@ -54,12 +54,14 @@ buildPythonPackage rec {
   # propogating from matplotlib. see matplotlib/default.nix.
   doCheck = false;
 
-  pythonImportsCheck = ["xgi"];
+  pythonImportsCheck = [ "xgi" ];
 
   meta = with lib; {
-    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${builtins.replaceStrings ["."] [""] version}";
+    changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${
+      builtins.replaceStrings ["."] [""] version
+    }";
     description = "Software for higher-order networks";
     homepage = "https://xgi.readthedocs.io/";
-    license = with licenses; [bsd3];
+    license = with licenses; [ bsd3 ];
   };
 }
