From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libf2c: mark cross as broken
Date: Fri, 03 Jan 2025 13:32:53 +0000
Message-ID: <370600.patch.96e83da688bf@nixpkgs.nixlore.dev>
In-Reply-To: <370600@nixpkgs.nixlore.dev>
References: <370600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370600/commits/96e83da688bfbac30db4fb99a0d0350661b8d514
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libf2c/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libf2c/package.nix b/pkgs/by-name/li/libf2c/package.nix
index 8ca63143545d..5c45409c2cd0 100644
--- a/pkgs/by-name/li/libf2c/package.nix
+++ b/pkgs/by-name/li/libf2c/package.nix
@@ -20,9 +20,15 @@ stdenv.mkDerivation rec {
     unzip ${src}
   '';
 
+  postPatch = ''
+    substituteInPlace makefile.u \
+      --replace-fail "ld" "${stdenv.cc.targetPrefix}ld"
+  '';
+
   makeFlags = [
     "-f"
     "makefile.u"
+    "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
   installPhase = ''
@@ -44,5 +50,9 @@ stdenv.mkDerivation rec {
     homepage = "http://www.netlib.org/f2c/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
+    # Generates arith.h at build time. Uses non-standard fpu_control.h.
+    broken =
+      (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "glibc");
   };
 }
