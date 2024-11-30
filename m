From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dunst: add update script
Date: Sat, 30 Nov 2024 17:43:36 +0000
Message-ID: <360503.patch.1d9f567adaf2@nixpkgs.nixlore.dev>
In-Reply-To: <360503@nixpkgs.nixlore.dev>
References: <360503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360503/commits/1d9f567adaf2c542a309de20257930e524c09ffd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dunst/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index 3e91f374e327..e37b9df29274 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -24,6 +24,7 @@
   xorgproto,
   librsvg,
   testers,
+  nix-update-script,
   withX11 ? true,
   withWayland ? true,
 }:
@@ -98,7 +99,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "jq" "${lib.getExe jq}"
   '';
 
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Lightweight and customizable notification daemon";
