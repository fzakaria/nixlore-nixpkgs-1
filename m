From: "Joshua Hunt" <joshua.edward.hunt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmage: 1.4.51-dev_2024-01-30_19-35 -> 1.4.57-dev_2025-04-19_14-28
Date: Mon, 21 Apr 2025 18:16:19 +0000
Message-ID: <400590.patch.af25c4a278c0@nixpkgs.nixlore.dev>
In-Reply-To: <400590@nixpkgs.nixlore.dev>
References: <400590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400590/commits/af25c4a278c0db3f3018f715d2b59f47a2a7317d
X-GitHub-Login: FjolleJagt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmage/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 31b4b0aa883c..2fb74e7215a9 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.51-dev_2024-01-30_19-35";
+  version = "1.4.57-dev_2025-04-19_14-28";
 
   src = fetchurl {
     url = "http://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-ogi0hd2FoulTnc3gg5cpLwr4Jln71YA0WBBZFOT6apg=";
+    sha256 = "sha256-EeaUd81fqiPDqHiMP86E9gtdFi545PIBfCgb1i5Z5i0=";
   };
 
   preferLocalBuild = true;
@@ -23,10 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase =
     let
-      # upstream maintainers forgot to update version, so manual override for now
-      # strVersion = lib.substring 0 6 finalAttrs.version;
-      strVersion = "1.4.50";
-
+      strVersion = lib.substring 0 6 finalAttrs.version;
     in
     ''
       mkdir -p $out/bin
