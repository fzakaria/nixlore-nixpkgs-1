From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] firewalld: remove testsuite
Date: Thu, 13 Mar 2025 06:08:15 +0000
Message-ID: <389437.patch.2b32dee3c3fc@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/2b32dee3c3fc668cfa8015151cf62532dfc8669b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index d28f0ce70a89..466e25285a91 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -118,9 +118,13 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
-  postInstall = lib.optionalString (!withGui) ''
-    rm $out/bin/firewall-{applet,config}
-  '';
+  postInstall =
+    ''
+      rm -r $out/share/firewalld/testsuite
+    ''
+    + lib.optionalString (!withGui) ''
+      rm $out/bin/firewall-{applet,config}
+    '';
 
   dontWrapGApps = true;
   dontWrapQtApps = true;
@@ -134,10 +138,9 @@ stdenv.mkDerivation rec {
     '';
 
   postFixup = ''
-    chmod +x $out/share/firewalld/*.py $out/share/firewalld/testsuite/python/*.py $out/share/firewalld/testsuite/{,integration/}testsuite
-    patchShebangs --host $out/share/firewalld/testsuite/{,integration/}testsuite $out/share/firewalld/*.py
+    chmod +x $out/share/firewalld/*.py
+    patchShebangs --host $out/share/firewalld/*.py
     wrapPythonProgramsIn "$out/bin" "$out ${pythonPath}"
-    wrapPythonProgramsIn "$out/share/firewalld/testsuite/python" "$out ${pythonPath}"
   '';
 
   meta = {
