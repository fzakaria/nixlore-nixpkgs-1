From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memstream: cross-compilation fixes
Date: Sun, 06 Oct 2024 19:55:20 +0000
Message-ID: <346934.patch.5709115ac923@nixpkgs.nixlore.dev>
In-Reply-To: <346934@nixpkgs.nixlore.dev>
References: <346934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346934/commits/5709115ac9231cab456a11d13a70f0e768c640e2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `$(CC)` to pick up the prefixed compiler automatically; and
- Only run check phase when the builder can execute host binaries.
---
 pkgs/development/libraries/memstream/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/memstream/default.nix b/pkgs/development/libraries/memstream/default.nix
index 90505a56a931..7877718e6d35 100644
--- a/pkgs/development/libraries/memstream/default.nix
+++ b/pkgs/development/libraries/memstream/default.nix
@@ -9,13 +9,18 @@ stdenv.mkDerivation rec {
     sha256 = "0kvdb897g7nyviaz72arbqijk2g2wa61cmi3l5yh48rzr49r3a3a";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'cc' '$(CC)'
+  '';
+
   dontConfigure = true;
 
   postBuild = ''
     $AR rcs libmemstream.a memstream.o
   '';
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   checkPhase = ''
     runHook preCheck
 
