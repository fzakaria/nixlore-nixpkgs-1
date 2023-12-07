From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.gevent: add changelog to meta
Date: Thu, 07 Dec 2023 20:57:00 +0000
Message-ID: <272760.patch.51afca1afec8@nixpkgs.nixlore.dev>
In-Reply-To: <272760@nixpkgs.nixlore.dev>
References: <272760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272760/commits/51afca1afec878bb032a3f4ee4597168c26ce05b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 938cb99cf8fa..e7e6dc51d995 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -3,7 +3,6 @@
 , fetchpatch
 , buildPythonPackage
 , isPyPy
-, python
 , libev
 , cffi
 , cython_3
@@ -19,7 +18,7 @@
 buildPythonPackage rec {
   pname = "gevent";
   version = "22.10.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -68,6 +67,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Coroutine-based networking library";
     homepage = "http://www.gevent.org/";
+    changelog = "https://github.com/gevent/gevent/blob/${version}/CHANGES.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ bjornfor ];
     platforms = platforms.unix;
