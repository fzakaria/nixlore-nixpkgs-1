From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.wakeonlan: add changelog to meta
Date: Sat, 18 Nov 2023 07:57:40 +0000
Message-ID: <268255.patch.2e47245fe6f6@nixpkgs.nixlore.dev>
In-Reply-To: <268255@nixpkgs.nixlore.dev>
References: <268255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268255/commits/2e47245fe6f6a0dacf0a3ab2df8382718d375574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wakeonlan/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wakeonlan/default.nix b/pkgs/development/python-modules/wakeonlan/default.nix
index aeb1248425d9..392432ee0945 100644
--- a/pkgs/development/python-modules/wakeonlan/default.nix
+++ b/pkgs/development/python-modules/wakeonlan/default.nix
@@ -9,8 +9,9 @@
 buildPythonPackage rec {
   pname = "wakeonlan";
   version = "3.1.0";
+  pyproject = true;
+
   disabled = pythonOlder "3.6";
-  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "remcohaszing";
@@ -38,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for wake on lan";
     homepage = "https://github.com/remcohaszing/pywakeonlan";
+    changelog = "https://github.com/remcohaszing/pywakeonlan/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ peterhoeg ];
   };
