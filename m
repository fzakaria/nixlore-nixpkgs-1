From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mkspiffs: fix Darwin build
Date: Sat, 26 Apr 2025 01:14:12 +0000
Message-ID: <401924.patch.1baac6e836f6@nixpkgs.nixlore.dev>
In-Reply-To: <401924@nixpkgs.nixlore.dev>
References: <401924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401924/commits/1baac6e836f637515e0c85bab5e128b0c7a0cf01
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mkspiffs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 808b27dd687d..2a40ee19de95 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-oa6Lmo2yb66IjtEKkZyJBgM/p7rdvmrKfgNd2rAM/Lk=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-arch i386 -arch x86_64" ""
+  '';
+
   buildFlags = [ "dist" ];
 
   makeFlags = [
@@ -36,7 +41,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = "https://github.com/igrr/mkspiffs";
     maintainers = with maintainers; [ haslersn ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.all;
     mainProgram = "mkspiffs";
   };
 }
