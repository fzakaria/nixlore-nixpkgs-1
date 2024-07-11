From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] qodem: fix build on Darwin
Date: Thu, 11 Jul 2024 23:21:04 +0000
Message-ID: <326402.patch.8dd4be41db74@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/8dd4be41db740052762e9c5c94f2c4b43439ae65
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qodem/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qo/qodem/package.nix b/pkgs/by-name/qo/qodem/package.nix
index 7b791d032ef0..87fa8727cd7a 100644
--- a/pkgs/by-name/qo/qodem/package.nix
+++ b/pkgs/by-name/qo/qodem/package.nix
@@ -27,8 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ncurses
     SDL
-    gpm
     miniupnpc
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform gpm) [
+    gpm
+  ];
+
+  configureFlags = lib.optionals (!(lib.meta.availableOn stdenv.hostPlatform gpm)) [
+    "--disable-gpm"
   ];
 
   strictDeps = true;
@@ -50,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ embr ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.publicDomain;
+    platforms = lib.platforms.unix;
   };
 })
