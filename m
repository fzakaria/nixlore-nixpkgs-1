From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calamares: add .tests
Date: Thu, 06 Mar 2025 07:04:23 +0000
Message-ID: <387517.patch.4f4891ecf950@nixpkgs.nixlore.dev>
In-Reply-To: <387517@nixpkgs.nixlore.dev>
References: <387517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387517/commits/4f4891ecf95017e51ceb91cc5a037d8e5806a16d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way r-ryantm will warn in their PRs, also CI I think.
---
 pkgs/tools/misc/calamares/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index 73c779d9fe33..f71cd8711d66 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -3,6 +3,8 @@
 , qtbase, qtquickcontrols, qtsvg, qttools, qtwebengine, util-linux, tzdata
 , ckbcomp, xkeyboard_config, mkDerivation
 , nixos-extensions ? false
+# passthru.tests
+, calamares-nixos
 }:
 
 mkDerivation rec {
@@ -79,6 +81,10 @@ mkDerivation rec {
         -i CMakeLists.txt
   '';
 
+  passthru.tests = {
+    inherit calamares-nixos;
+  };
+
   meta = with lib; {
     description = "Distribution-independent installer framework";
     homepage = "https://calamares.io/";
