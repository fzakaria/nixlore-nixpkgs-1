From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] gtk4: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:39 +0000
Message-ID: <352129.patch.90c0ebfc8b49@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/90c0ebfc8b49c8ab4215d0ffc5eca8bf7695106a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 8a79a06560fc..5ceaa2864086 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -53,8 +53,6 @@
 , libexecinfo
 , broadwaySupport ? true
 , testers
-, apple-sdk
-, apple-sdk_10_15
 , darwinMinVersionHook
 }:
 
@@ -162,11 +160,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Required for GSettings schemas at runtime.
     # Will be picked up by wrapGAppsHook4.
     gsettings-desktop-schemas
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "10.15")
-  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin
-                   && lib.versionOlder apple-sdk.version "10.15") [
-      apple-sdk_10_15
   ];
 
   mesonFlags = [
