From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] compactor: fix build by pinning older boost
Date: Mon, 27 Jan 2025 21:50:02 +0000
Message-ID: <377415.patch.83fdee8d66e0@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/83fdee8d66e06302f3cba701af2a5877e8d285b4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/compactor/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
index 041c45f782f4..0486ade9b512 100644
--- a/pkgs/applications/networking/compactor/default.nix
+++ b/pkgs/applications/networking/compactor/default.nix
@@ -5,7 +5,7 @@
   asciidoctor,
   autoreconfHook,
   pkg-config,
-  boost,
+  boost186,
   libctemplate,
   libmaxminddb,
   libpcap,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
-    boost
+    boost186
     libctemplate
     libmaxminddb
     libpcap
@@ -69,8 +69,8 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--with-boost-libdir=${boost.out}/lib"
-    "--with-boost=${boost.dev}"
+    "--with-boost-libdir=${boost186.out}/lib"
+    "--with-boost=${boost186.dev}"
   ];
   enableParallelBuilding = true;
 
