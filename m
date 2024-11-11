From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfilezilla: 0.47.0 -> 0.49.0
Date: Mon, 11 Nov 2024 13:03:40 +0000
Message-ID: <355203.patch.abe5d2cdef6d@nixpkgs.nixlore.dev>
In-Reply-To: <355203@nixpkgs.nixlore.dev>
References: <355203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355203/commits/abe5d2cdef6de5d0362e8ecc4d7502c1c4f75932
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfilezilla/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
index bbbcb81797af..70fa8a793ba2 100644
--- a/pkgs/development/libraries/libfilezilla/default.nix
+++ b/pkgs/development/libraries/libfilezilla/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, fetchurl
+, fetchsvn
 , autoreconfHook
 , gettext
 , gnutls
@@ -10,13 +10,14 @@
 , ApplicationServices
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libfilezilla";
-  version = "0.47.0";
+  version = "0.49.0";
 
-  src = fetchurl {
-    url = "https://download.filezilla-project.org/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-YYpYa2E773EKYzxCv92mFmbLsPyKkq1JA2HQvJHFg0E=";
+  src = fetchsvn {
+    url = "https://svn.filezilla-project.org/svn/libfilezilla/trunk";
+    rev = "11192";
+    hash = "sha256-fm1cenGwYcPz0TtMzbPXrZA7nAzwo8toBNA9cW2Gnh0=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
