From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: 4.2.9 -> 4.2.12
Date: Wed, 11 Jun 2025 21:09:26 +0000
Message-ID: <415967.patch.215863533918@nixpkgs.nixlore.dev>
In-Reply-To: <415967@nixpkgs.nixlore.dev>
References: <415967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415967/commits/215863533918e3ffb66f8d6e5bcdf5562cae5e83
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-5601 / https://www.wireshark.org/security/wnpa-sec-2025-02.html
Fixes CVE-2025-1492 / https://www.wireshark.org/security/wnpa-sec-2025-01.html

Changes:
https://www.wireshark.org/docs/relnotes/wireshark-4.2.10.html
https://www.wireshark.org/docs/relnotes/wireshark-4.2.11.html
https://www.wireshark.org/docs/relnotes/wireshark-4.2.12.html
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index ba9884cd2530..b1a462c08ed9 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -58,7 +58,7 @@ assert withQt -> qt6 != null;
 
 stdenv.mkDerivation rec {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.2.9";
+  version = "4.2.11";
 
   outputs = [
     "out"
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     repo = "wireshark";
     owner = "wireshark";
     rev = "v${version}";
-    hash = "sha256-4GnDHGfd2FUOhel8/ZCzAH1iuUz1nTPdAAUCTcY0R5E=";
+    hash = "sha256-/P/JJKke2Y2iDs3w4x90YnHirG+jkldF71uJ3oTBvx4=";
   };
 
   patches = [
