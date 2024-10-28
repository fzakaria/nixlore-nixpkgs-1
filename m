From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jellyfin-ffmpeg: update meta
Date: Mon, 28 Oct 2024 19:47:32 +0000
Message-ID: <351966.patch.6a58a2324aa5@nixpkgs.nixlore.dev>
In-Reply-To: <351966@nixpkgs.nixlore.dev>
References: <351966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351966/commits/6a58a2324aa5e6af0f6724aecae8c7453ce6c119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 2e44580b0920..16cd0663345d 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -32,11 +32,12 @@ in
     ${old.postPatch or ""}
   '';
 
-  meta = with lib; {
+  meta = {
+    inherit (old.meta) license mainProgram;
+    changelog = "https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v${version}";
     description = "${old.meta.description} (Jellyfin fork)";
     homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ justinas ];
+    maintainers = with lib.maintainers; [ justinas ];
     pkgConfigModules = [ "libavutil" ];
   };
 })
