From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vncrec: fix bulid with gcc 14
Date: Sun, 09 Mar 2025 23:55:10 +0000
Message-ID: <388570.patch.cc27694eba57@nixpkgs.nixlore.dev>
In-Reply-To: <388570@nixpkgs.nixlore.dev>
References: <388570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388570/commits/cc27694eba5703c432f3d6fff844d22c0ccba14b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vn/vncrec/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 8b20aeb546d9..859d202c7e2e 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -27,6 +27,15 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "format" ];
 
+  postPatch = ''
+    substituteInPlace vncpasswd/vncpasswd.c \
+      --replace-fail "return;" "return 0;"
+
+    sed -i '7i #include <stdlib.h>' vncconnect/vncconnect.c
+    sed -i '8i #include <string.h>' vncconnect/vncconnect.c
+    sed -i '31i #include <time.h>' libvncauth/vncauth.c
+  '';
+
   nativeBuildInputs = [
     imake
     gccmakedep
