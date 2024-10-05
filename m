From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lilv: remove unnecessary search path for LV2 plugins
Date: Sat, 05 Oct 2024 18:35:03 +0000
Message-ID: <346713.patch.ba3ad022bad5@nixpkgs.nixlore.dev>
In-Reply-To: <346713@nixpkgs.nixlore.dev>
References: <346713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346713/commits/ba3ad022bad53bc1d1ca75c63f5981f98700b732
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lilv/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
index 89b3f77a405a..f0c2aa304546 100644
--- a/pkgs/development/libraries/audio/lilv/default.nix
+++ b/pkgs/development/libraries/audio/lilv/default.nix
@@ -44,8 +44,7 @@ stdenv.mkDerivation rec {
       + "~/.nix-profile/lib/lv2")
     ++ lib.optional stdenv.isLinux  (lib.mesonOption "default_lv2_path"
       "~/.lv2:/usr/local/lib/lv2:/usr/lib/lv2:"
-      + "~/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2:"
-      + "/etc/profiles/per-user/$USER/lib/lv2");
+      + "~/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2");
 
   passthru = {
     tests = {
