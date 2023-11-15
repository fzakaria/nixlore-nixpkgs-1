From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mkosi: add man page
Date: Wed, 15 Nov 2023 17:39:45 +0000
Message-ID: <267707.patch.3f5b64f3c751@nixpkgs.nixlore.dev>
In-Reply-To: <267707@nixpkgs.nixlore.dev>
References: <267707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267707/commits/3f5b64f3c751a02e920c5b296811b0dffbcf2d9a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 6b23aeeb9e02..9e56a1b425af 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -5,6 +5,7 @@
 , python3
 , bubblewrap
 , systemd
+, pandoc
 
   # Python packages
 , setuptools
@@ -63,6 +64,8 @@ buildPythonApplication rec {
   version = "19";
   format = "pyproject";
 
+  outputs = [ "out" "man" ];
+
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "mkosi";
@@ -84,6 +87,7 @@ buildPythonApplication rec {
   '';
 
   nativeBuildInputs = [
+    pandoc
     setuptools
     setuptools-scm
     wheel
@@ -96,10 +100,19 @@ buildPythonApplication rec {
     qemu
   ];
 
+  postBuild = ''
+    ./tools/make-man-page.sh
+  '';
+
   checkInputs = [
     pytestCheckHook
   ];
 
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    mv mkosi/resources/mkosi.1 $out/share/man/man1/
+  '';
+
   makeWrapperArgs = [
     "--set MKOSI_INTERPRETER ${python3pefile}/bin/python3"
     "--prefix PYTHONPATH : \"$PYTHONPATH\""
