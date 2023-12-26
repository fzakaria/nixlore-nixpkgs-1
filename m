From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/62] ayatana-indicator-datetime: Update to new passthru.ayatana-indicators format
Date: Tue, 26 Dec 2023 13:37:37 +0000
Message-ID: <276919.patch.24014e1975ee@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919/commits/24014e1975ee0a0e3ab896062411b962861c3310
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-datetime/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index b04a0611367e..f280e00b1cb5 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -130,7 +130,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    ayatana-indicators = [ "ayatana-indicator-datetime" ];
+    ayatana-indicators = {
+      ayatana-indicator-datetime = [
+        "ayatana"
+        "lomiri"
+      ];
+    };
     tests = {
       inherit (nixosTests) ayatana-indicators;
     };
