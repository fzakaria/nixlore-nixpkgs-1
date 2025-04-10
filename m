From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ayatana-indicator-bluetooth: Add lomiri indicator test to passthru.tests
Date: Thu, 10 Apr 2025 21:00:08 +0000
Message-ID: <397807.patch.425e3d052a52@nixpkgs.nixlore.dev>
In-Reply-To: <397807@nixpkgs.nixlore.dev>
References: <397807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397807/commits/425e3d052a52188766c6c9bee5993cf3ac81f64c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
index 451aade5bc9d..cca64e866ca5 100644
--- a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
@@ -65,8 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
         "lomiri"
       ];
     };
+    tests = {
+      startup = nixosTests.ayatana-indicators;
+      lomiri = nixosTests.lomiri.desktop-ayatana-indicator-bluetooth;
+    };
     updateScript = gitUpdater { };
-    tests.vm = nixosTests.ayatana-indicators;
   };
 
   meta = {
