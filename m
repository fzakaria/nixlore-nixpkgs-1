From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wla-dx: 9.11 -> 10.6
Date: Wed, 12 Mar 2025 19:25:42 +0000
Message-ID: <389325.patch.e2c7748a167c@nixpkgs.nixlore.dev>
In-Reply-To: <389325@nixpkgs.nixlore.dev>
References: <389325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389325/commits/e2c7748a167c30a3c6a9534a11786a079e4d8350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wla-dx/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
index c0e871b853b0..317bd36b00dc 100644
--- a/pkgs/by-name/wl/wla-dx/package.nix
+++ b/pkgs/by-name/wl/wla-dx/package.nix
@@ -7,27 +7,31 @@
 
 stdenv.mkDerivation rec {
   pname = "wla-dx";
-  version = "9.11";
+  version = "10.6";
 
   src = fetchFromGitHub {
     owner = "vhelin";
     repo = "wla-dx";
-    rev = "v${version}-fix";
-    sha256 = "0sz1vqafl7ii3z1710sk0ilvczv8pb4b6lkmg9pr7hqj3kaxndii";
+    tag = "v${version}";
+    hash = "sha256-t+X1Y1NhAGi4NOPik2fuLZAR3A7NQMAkSgWvqAFaIik=";
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install binaries/* $out/bin
+
+    runHook postInstall
   '';
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.villehelin.com/wla.html";
     description = "Yet Another GB-Z80/Z80/6502/65C02/6510/65816/HUC6280/SPC-700 Multi Platform Cross Assembler Package";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ matthewbauer ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ matthewbauer ];
+    platforms = lib.platforms.all;
   };
 }
