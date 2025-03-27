From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatling: fix build with gcc14
Date: Thu, 27 Mar 2025 21:16:04 +0000
Message-ID: <393827.patch.fb7471106bb4@nixpkgs.nixlore.dev>
In-Reply-To: <393827@nixpkgs.nixlore.dev>
References: <393827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393827/commits/fb7471106bb43bccd54377e33d5b88089d115431
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause of the error was actually a main without return type is a
probe program, causing the probes to fail.
---
 pkgs/by-name/ga/gatling/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gatling/package.nix b/pkgs/by-name/ga/gatling/package.nix
index 1a3e2a2e4f29..bf457905254c 100644
--- a/pkgs/by-name/ga/gatling/package.nix
+++ b/pkgs/by-name/ga/gatling/package.nix
@@ -30,8 +30,10 @@ stdenv.mkDerivation rec {
   ];
 
   configurePhase = ''
-    substituteInPlace Makefile --replace "/usr/local" "$out"
-    substituteInPlace GNUmakefile --replace "/opt/diet" "$out"
+    substituteInPlace Makefile --replace-fail "/usr/local" "$out"
+    substituteInPlace GNUmakefile --replace-fail "/opt/diet" "$out"
+    substituteInPlace tryalloca.c --replace-fail "main() {" "int main() {"
+    substituteInPlace trysocket.c --replace-fail "main() {" "int main() {"
   '';
 
   buildPhase = ''
