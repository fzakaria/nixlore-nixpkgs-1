From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa: reenable XA for now
Date: Sun, 23 Mar 2025 19:17:08 +0000
Message-ID: <392492.patch.a9df43c4293b@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492/commits/a9df43c4293b355e07998bf0f24cc2b325a54883
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 14f98cb9d407..024011333668 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -200,7 +200,11 @@ in stdenv.mkDerivation {
 
     (lib.mesonBool "gallium-nine" false) # Direct3D9 in Wine, largely supplanted by DXVK
     (lib.mesonBool "osmesa" false) # deprecated upstream
-    (lib.mesonEnable "gallium-xa" false) # old and mostly dead
+
+    # Only used by xf86-video-vmware, which has more features than VMWare's KMS driver,
+    # so we're keeping it for now. Should be removed when that's no longer the case.
+    # See: https://github.com/NixOS/nixpkgs/pull/392492
+    (lib.mesonEnable "gallium-xa" true)
 
     (lib.mesonBool "teflon" true) # TensorFlow frontend
 
