From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fix linting issues
Date: Tue, 06 Aug 2024 10:42:50 +0000
Message-ID: <332689.patch.6f40e922ee86@nixpkgs.nixlore.dev>
In-Reply-To: <332689@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689/commits/6f40e922ee86a85129c9b3d50af415f6ffcec02b
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/frigate/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
index 9920df63cafa..c51734861b4d 100644
--- a/pkgs/applications/video/frigate/default.nix
+++ b/pkgs/applications/video/frigate/default.nix
@@ -95,8 +95,7 @@ python.pkgs.buildPythonApplication rec {
 
     substituteInPlace frigate/events/audio.py \
       --replace-warn "/cpu_audio_model.tflite" "${audio_model}" \
-      --replace-warn "/audio-labelmap.txt" "${placeholder "out"}/share/frigate/audio-labelmap.txt"      
-
+      --replace-warn "/audio-labelmap.txt" "${placeholder "out"}/share/frigate/audio-labelmap.txt"
 
     substituteInPlace frigate/app.py \
       --replace-warn "Router(migrate_db)" 'Router(migrate_db, "${placeholder "out"}/share/frigate/migrations")'
