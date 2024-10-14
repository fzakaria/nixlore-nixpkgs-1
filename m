From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: remove qt5.mkDerivation usage
Date: Mon, 14 Oct 2024 07:22:25 +0000
Message-ID: <348468.patch.b99dfb1cc792@nixpkgs.nixlore.dev>
In-Reply-To: <348468@nixpkgs.nixlore.dev>
References: <348468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348468/commits/b99dfb1cc792d1c7a4f1cefe2ff4a753ae3e2110
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841

wrapQtAppsHook appears to already
have been added when building this for
 qt5, thanks to flavorInfo.
---
 pkgs/tools/security/pinentry/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index faf96b7263b4..7392d39a52f1 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -62,11 +62,8 @@ let
     let
       enableFeaturePinentry =
         f: lib.enableFeature (lib.elem f buildFlavors) ("pinentry-" + flavorInfo.${f}.flag);
-
-      pinentryMkDerivation =
-        if (lib.elem "qt5" buildFlavors) then libsForQt5.mkDerivation else stdenv.mkDerivation;
     in
-    pinentryMkDerivation rec {
+    stdenv.mkDerivation rec {
       pname = "pinentry-${pinentryExtraPname}";
       version = "1.3.1";
 
