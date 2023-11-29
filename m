From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvScripts.mpv-webm: Set `updateScript`
Date: Wed, 29 Nov 2023 11:29:09 +0000
Message-ID: <270920.patch.f171058dcc57@nixpkgs.nixlore.dev>
In-Reply-To: <270920@nixpkgs.nixlore.dev>
References: <270920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270920/commits/f171058dcc574168b9e683ef1dae2bd97e7b9d8d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-webm.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-webm.nix b/pkgs/applications/video/mpv/scripts/mpv-webm.nix
index 2bf189511dcc..b155846750dc 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-webm.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-webm.nix
@@ -2,6 +2,7 @@
 , buildLua
 , fetchFromGitHub
 , luaPackages
+, nix-update-script
 }:
 
 buildLua {
@@ -19,6 +20,10 @@ buildLua {
   nativeBuildInputs = [ luaPackages.moonscript ];
   scriptPath = "build/webm.lua";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     description = "Simple WebM maker for mpv, with no external dependencies";
     homepage = "https://github.com/ekisu/mpv-webm";
