From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] python3Packages.cpycppyy: Suggested changes
Date: Tue, 28 Jan 2025 10:32:40 +0000
Message-ID: <377524.patch.59352cf279e0@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/59352cf279e073360deddf5ebf65a554440777d6
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index 24ffece81610..6d52f2c6c894 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -20,6 +20,9 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wlav";
     repo = pname;
+    # Uncomment and replace rev & hash lines when a new release occurs within CPyCppyy.
+    #tag = "CPyCppyy-${version}";
+    #hash = "sha256-9y0BHYMQyKUC3JTlozSv167rA2hN2IP2J0a1e/1en0o=";
     rev = "8bd9d9e10d658a33294a4ba9b2251bf1f9223469";
     hash = "sha256-IEwdJSXG6diz7j2N7WQys5na7+xj1CYu7J3FCkW9/AQ=";
   };
@@ -42,8 +45,6 @@ buildPythonPackage rec {
     ./cpycppy-setup.patch
   ];
 
-  dontUseCmakeConfigure = true;
-
   configurePhase = ''
     runHook preConfigure
     sed -i "s|%cflags_placeholder%|return '${lib.optionalString stdenv.hostPlatform.isLinux "-pthread"} -std=c++2a'|" setup.py
@@ -61,10 +62,10 @@ buildPythonPackage rec {
     cp libcppyy.so $out/${python3.sitePackages}/
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/wlav/CPyCppyy";
     description = "CPyCppyy: Python-C++ bindings interface based on Cling/LLVM";
-    license = licenses.bsd3Lbnl;
-    maintainers = with maintainers; [ kittywitch ];
+    license = lib.licenses.bsd3Lbnl;
+    maintainers = with lib.maintainers; [ kittywitch ];
   };
 }
