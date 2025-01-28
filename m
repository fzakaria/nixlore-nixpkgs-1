From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] python3Packages.cppyy: Suggested changes
Date: Tue, 28 Jan 2025 10:32:41 +0000
Message-ID: <377524.patch.ad5ef5429efc@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/ad5ef5429efccada097cb59d47d52a9241fcd8dd
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cppyy/default.nix b/pkgs/development/python-modules/cppyy/default.nix
index 042c332af956..9eb791f11626 100644
--- a/pkgs/development/python-modules/cppyy/default.nix
+++ b/pkgs/development/python-modules/cppyy/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "wlav";
-    repo = pname;
+    repo = "cppyy";
     tag = "${pname}-${version}";
     hash = "sha256-Q40zV7t7iQBJKjqpsvhqcsVtwuYzJkfBRoT1iQxh6rc=";
   };
@@ -39,10 +39,10 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/wlav/cppyy";
     description = "Python C++ bindings interface based on Cling/LLVM";
-    license = licenses.bsd3Lbnl;
-    maintainers = with maintainers; [ kittywitch ];
+    license = lib.licenses.bsd3Lbnl;
+    maintainers = with lib.maintainers; [ kittywitch ];
   };
 }
