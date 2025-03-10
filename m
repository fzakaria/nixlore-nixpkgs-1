From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.enlighten: no with lib; in meta
Date: Mon, 10 Mar 2025 12:20:10 +0000
Message-ID: <388674.patch.d42e03d24ff4@nixpkgs.nixlore.dev>
In-Reply-To: <388674@nixpkgs.nixlore.dev>
References: <388674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388674/commits/d42e03d24ff407bda6d8292369f4857fceb1b62a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enlighten/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/enlighten/default.nix b/pkgs/development/python-modules/enlighten/default.nix
index 13f4a36420cc..d16713dbcc9f 100644
--- a/pkgs/development/python-modules/enlighten/default.nix
+++ b/pkgs/development/python-modules/enlighten/default.nix
@@ -43,11 +43,11 @@ buildPythonPackage rec {
       "test_autorefresh"
     ];
 
-  meta = with lib; {
+  meta = {
     description = "Enlighten Progress Bar for Python Console Apps";
     homepage = "https://github.com/Rockhopper-Technologies/enlighten";
     changelog = "https://github.com/Rockhopper-Technologies/enlighten/releases/tag/${version}";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ veprbl ];
+    license = with lib.licenses; [ mpl20 ];
+    maintainers = with lib.maintainers; [ veprbl ];
   };
 }
