From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] networkmanager-iodine: Fix update script
Date: Sat, 01 Jun 2024 13:13:45 +0000
Message-ID: <316417.patch.842621827567@nixpkgs.nixlore.dev>
In-Reply-To: <316417@nixpkgs.nixlore.dev>
References: <316417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316417/commits/842621827567f5fbbbe48c5fb717cee7bea7cdec
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/iodine/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/iodine/default.nix b/pkgs/tools/networking/networkmanager/iodine/default.nix
index 5f86c086502f..0aa607ca2a05 100644
--- a/pkgs/tools/networking/networkmanager/iodine/default.nix
+++ b/pkgs/tools/networking/networkmanager/iodine/default.nix
@@ -11,7 +11,7 @@
   libsecret,
   gtk3,
   withGnome ? true,
-  gnome,
+  unstableGitUpdater,
   fetchpatch,
   libnma,
   glib,
@@ -76,9 +76,8 @@ stdenv.mkDerivation {
   };
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "NetworkManager-iodine";
-      attrPath = "networkmanager-iodine";
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
     };
 
     networkManagerPlugin = "VPN/nm-iodine-service.name";
