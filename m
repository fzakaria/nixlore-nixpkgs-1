From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] input-leap: Backport fix for crash on qt6.8
Date: Sat, 28 Dec 2024 15:25:43 +0000
Message-ID: <368841.patch.9ce020936f21@nixpkgs.nixlore.dev>
In-Reply-To: <368841@nixpkgs.nixlore.dev>
References: <368841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368841/commits/9ce020936f2188a29ea470786d1494623a943b0a
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add upstream commit as patch to fix crash on qt6.8
https://github.com/input-leap/input-leap/issues/2067
---
 pkgs/applications/misc/input-leap/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index fc43fe749fea..68287ee614a3 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
 
   withLibei ? true,
@@ -64,6 +65,14 @@ stdenv.mkDerivation rec {
       libportal
     ];
 
+  patches = [
+    (fetchpatch2 {
+      # Upstream fix for crash on qt6.8 https://github.com/input-leap/input-leap/issues/2067
+      url = "https://github.com/input-leap/input-leap/commit/2641bc502e16b1fb7372b43e94d4b894cbc71279.patch?full_index=1";
+      hash = "sha256-LV09ITcE0ihKMByM5wiRetGwKbPrJbVY6HjZLqa8Dcs=";
+    })
+  ];
+
   cmakeFlags = [
     "-DINPUTLEAP_REVISION=${builtins.substring 0 8 src.rev}"
   ] ++ lib.optional withLibei "-DINPUTLEAP_BUILD_LIBEI=ON";
