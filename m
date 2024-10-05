From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lilv: add meson options to include Nix and NixOS specific paths for the default lv2 plugin search
Date: Sat, 05 Oct 2024 18:35:02 +0000
Message-ID: <346713.patch.c31e8384dd91@nixpkgs.nixlore.dev>
In-Reply-To: <346713@nixpkgs.nixlore.dev>
References: <346713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346713/commits/c31e8384dd91864330b19105e932be0fc8e9673c
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lilv/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
index fdd50d8af937..89b3f77a405a 100644
--- a/pkgs/development/libraries/audio/lilv/default.nix
+++ b/pkgs/development/libraries/audio/lilv/default.nix
@@ -32,10 +32,20 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ lv2 ];
 
   mesonFlags = [
-    "-Ddocs=disabled"
+    (lib.mesonOption "docs" "disabled")
     # Tests require building a shared library.
     (lib.mesonEnable "tests" (!stdenv.hostPlatform.isStatic))
-  ];
+  ] # Add nix and NixOS specific lv2 paths
+    # The default values are from: https://github.com/lv2/lilv/blob/master/src/lilv_config.h
+    ++ lib.optional stdenv.isDarwin  (lib.mesonOption "default_lv2_path"
+      "~/.lv2:~/Library/Audio/Plug-Ins/LV2:"
+      + "/usr/local/lib/lv2:/usr/lib/lv2:"
+      + "/Library/Audio/Plug-Ins/LV2:"
+      + "~/.nix-profile/lib/lv2")
+    ++ lib.optional stdenv.isLinux  (lib.mesonOption "default_lv2_path"
+      "~/.lv2:/usr/local/lib/lv2:/usr/lib/lv2:"
+      + "~/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2:"
+      + "/etc/profiles/per-user/$USER/lib/lv2");
 
   passthru = {
     tests = {
