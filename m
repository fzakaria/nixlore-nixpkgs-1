From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-browsed: Fix cross-compilation RiscV
Date: Tue, 20 May 2025 05:14:22 +0000
Message-ID: <408946.patch.8ae40661d1ad@nixpkgs.nixlore.dev>
In-Reply-To: <408946@nixpkgs.nixlore.dev>
References: <408946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408946/commits/8ae40661d1ad7fbb6d77080a9918a4fd28aee433
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-browsed/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups-browsed/package.nix b/pkgs/by-name/cu/cups-browsed/package.nix
index 169bfda6e3bc..7db6cb771a95 100644
--- a/pkgs/by-name/cu/cups-browsed/package.nix
+++ b/pkgs/by-name/cu/cups-browsed/package.nix
@@ -24,15 +24,17 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    pkg-config
     cups
+    glib # Required for gdbus-codegen
+    pkg-config
   ];
 
   buildInputs = [
     avahi
+    cups
+    glib
     libcupsfilters
     libppd
-    glib
   ];
 
   configureFlags = [
