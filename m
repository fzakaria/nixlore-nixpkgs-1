From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qq: change wrapGAppsHook to makeWrapper (#284788)"
Date: Sun, 31 Mar 2024 07:41:12 +0000
Message-ID: <300437.patch.8133c9cb07f6@nixpkgs.nixlore.dev>
In-Reply-To: <300437@nixpkgs.nixlore.dev>
References: <300437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300437/commits/8133c9cb07f6fa187b225e1f96dd01ea0dc9efcd
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3035895d134a63076827cfecfe4b288780af60fe.
---
 .../applications/networking/instant-messengers/qq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
index 7f940312a991..0f02f0413506 100644
--- a/pkgs/applications/networking/instant-messengers/qq/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qq/default.nix
@@ -19,7 +19,7 @@
 , vips
 , at-spi2-core
 , autoPatchelfHook
-, makeWrapper
+, wrapGAppsHook
 }:
 
 let
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    makeWrapper
+    wrapGAppsHook
     dpkg
   ];
 
