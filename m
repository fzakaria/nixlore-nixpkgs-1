From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlcopyeditor: fix build with libxml2 2.14
Date: Fri, 11 Jul 2025 18:31:01 +0000
Message-ID: <424381.patch.3ee23e403ba5@nixpkgs.nixlore.dev>
In-Reply-To: <424381@nixpkgs.nixlore.dev>
References: <424381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424381/commits/3ee23e403ba5d37124f85166438581bb8bb27456
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlcopyeditor/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
index 6e614460b8b6..345fcd776e9a 100644
--- a/pkgs/by-name/xm/xmlcopyeditor/package.nix
+++ b/pkgs/by-name/xm/xmlcopyeditor/package.nix
@@ -27,10 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   # error: cannot initialize a variable of type 'xmlErrorPtr' (aka '_xmlError *')
   #        with an rvalue of type 'const xmlError *' (aka 'const _xmlError *')
-  postPatch = ''
-    substituteInPlace src/wraplibxml.cpp \
-      --replace-fail "xmlErrorPtr err" "const xmlError *err"
-  '';
+  postPatch =
+    ''
+      substituteInPlace src/wraplibxml.cpp \
+        --replace-fail "xmlErrorPtr err" "const xmlError *err"
+    ''
+    # error: invalid type argument of unary '*' (have 'long int')
+    + ''
+      substituteInPlace src/wraplibxml.cpp \
+        --replace-fail "initGenericErrorDefaultFunc ( NULL )" "xmlSetGenericErrorFunc( nullptr , nullptr )"
+    '';
 
   nativeBuildInputs = [
     intltool
