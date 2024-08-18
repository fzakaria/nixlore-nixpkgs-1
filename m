From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] karabiner-elements: refactor meta
Date: Sun, 18 Aug 2024 22:55:36 +0000
Message-ID: <335700.patch.fa35b059552c@nixpkgs.nixlore.dev>
In-Reply-To: <335700@nixpkgs.nixlore.dev>
References: <335700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335700/commits/fa35b059552c02693c57321383eb9f3673a5feec
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/karabiner-elements/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
index b2e7d1235bb3..1d2d6834e0ed 100644
--- a/pkgs/os-specific/darwin/karabiner-elements/default.nix
+++ b/pkgs/os-specific/darwin/karabiner-elements/default.nix
@@ -56,11 +56,12 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = ./updater.sh;
 
-  meta = with lib; {
-    description = "Karabiner-Elements is a powerful utility for keyboard customization on macOS Sierra (10.12) or later";
+  meta = {
+    changelog = "https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v${version}";
+    description = "Karabiner-Elements is a powerful utility for keyboard customization on macOS Ventura (13) or later";
     homepage = "https://karabiner-elements.pqrs.org/";
-    platforms = platforms.darwin;
+    license = lib.licenses.unlicense;
     maintainers = [ ];
-    license = licenses.unlicense;
+    platforms = lib.platforms.darwin;
   };
 }
