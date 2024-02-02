From: "Kamilla Ova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnl: 3.8.0 -> 3.9.0
Date: Fri, 02 Feb 2024 05:21:32 +0000
Message-ID: <285700.patch.60561bdef615@nixpkgs.nixlore.dev>
In-Reply-To: <285700@nixpkgs.nixlore.dev>
References: <285700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285700/commits/60561bdef6157202b2112dbd552d47cf5e915cb4
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libnl/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/libnl/default.nix b/pkgs/os-specific/linux/libnl/default.nix
index 68f4ee20df88..f8c86f41245c 100644
--- a/pkgs/os-specific/linux/libnl/default.nix
+++ b/pkgs/os-specific/linux/libnl/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libnl";
-  version = "3.8.0";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     repo = "libnl";
     owner = "thom311";
     rev = "libnl${lib.replaceStrings ["."] ["_"] version}";
-    hash = "sha256-zVpoRlB5xDfo6wJkCJGGptuCXkNkriudtZF2Job9YD4=";
+    hash = "sha256-dwHIu4kL9PPy7+r1mIdcWiib+ZyEX60MIbOGsE+x+08=";
   };
 
   outputs = [ "bin" "dev" "out" "man" ] ++ lib.optional pythonSupport "py";
@@ -45,9 +45,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional pythonSupport swig;
 
   postBuild = lib.optionalString (pythonSupport) ''
-      cd python
-      ${python.pythonOnBuildForHost.interpreter} setup.py install --prefix=../pythonlib
-      cd -
+    pushd python
+    ${python.pythonOnBuildForHost.interpreter} setup.py install --prefix=../pythonlib
+    popd
   '';
 
   postFixup = lib.optionalString pythonSupport ''
