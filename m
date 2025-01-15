From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabw: fix cross build
Date: Wed, 15 Jan 2025 08:02:07 +0000
Message-ID: <373958.patch.4223750bceef@nixpkgs.nixlore.dev>
In-Reply-To: <373958@nixpkgs.nixlore.dev>
References: <373958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373958/commits/4223750bceef1f9e93f2061d5366dbbb3c6906f8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libabw/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libabw/package.nix b/pkgs/by-name/li/libabw/package.nix
index 083e4ad7be0a..a6c8be817e80 100644
--- a/pkgs/by-name/li/libabw/package.nix
+++ b/pkgs/by-name/li/libabw/package.nix
@@ -27,14 +27,16 @@ stdenv.mkDerivation rec {
     sed -i 's,^CPPFLAGS.*,\0 -DBOOST_ERROR_CODE_HEADER_ONLY -DBOOST_SYSTEM_NO_DEPRECATED,' src/lib/Makefile.in
   '';
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    boost
+  nativeBuildInputs = [
     doxygen
     gperf
+    perl
+    pkg-config
+  ];
+  buildInputs = [
+    boost
     librevenge
     libxml2
-    perl
     zlib
   ];
 
