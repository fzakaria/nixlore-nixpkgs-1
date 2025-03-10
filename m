From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] signal-desktop-source: copy app launch test
Date: Mon, 10 Mar 2025 01:41:07 +0000
Message-ID: <388586.patch.4b91de61410a@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586/commits/4b91de61410ac7ebd0c5a730e93b6f3f7157726c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-source/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
index 96e4a9035525..a085ec0fe610 100644
--- a/pkgs/by-name/si/signal-desktop-source/package.nix
+++ b/pkgs/by-name/si/signal-desktop-source/package.nix
@@ -16,6 +16,7 @@
   copyDesktopItems,
   replaceVars,
   noto-fonts-color-emoji,
+  nixosTests,
   withAppleEmojis ? false,
 }:
 let
@@ -189,6 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit sqlcipher-signal-extension libsignal-node;
+    tests.application-launch = nixosTests.signal-desktop;
   };
 
   meta = {
