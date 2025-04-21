From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.uncertainties: no with lib; in meta
Date: Mon, 21 Apr 2025 23:17:39 +0000
Message-ID: <400685.patch.8128069a9e23@nixpkgs.nixlore.dev>
In-Reply-To: <400685@nixpkgs.nixlore.dev>
References: <400685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400685/commits/8128069a9e238ba97440b7aceeb30ab7f381e8fe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncertainties/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 9fc0a96267a5..7ca7d6954155 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -39,10 +39,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "uncertainties" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://pythonhosted.org/uncertainties/";
     description = "Transparent calculations with uncertainties on the quantities involved (aka error propagation)";
-    maintainers = with maintainers; [ rnhmjoj ];
-    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+    license = lib.licenses.bsd3;
   };
 }
