From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] libretro.easyrpg: set passthru.updateScript to null
Date: Fri, 10 Jan 2025 18:16:20 +0000
Message-ID: <372719.patch.d4eecb631688@nixpkgs.nixlore.dev>
In-Reply-To: <372719@nixpkgs.nixlore.dev>
References: <372719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372719/commits/d4eecb631688310d654fea927cff320df55985e6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/easyrpg.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/easyrpg.nix b/pkgs/applications/emulators/libretro/cores/easyrpg.nix
index d28a571ba576..e95d443f06f4 100644
--- a/pkgs/applications/emulators/libretro/cores/easyrpg.nix
+++ b/pkgs/applications/emulators/libretro/cores/easyrpg.nix
@@ -67,6 +67,9 @@ mkLibretroCore {
   ];
   makefile = "Makefile";
 
+  # Do not update automatically since we want to pin a specific version
+  passthru.updateScript = null;
+
   meta = {
     description = "EasyRPG Player libretro port";
     homepage = "https://github.com/EasyRPG/Player";
