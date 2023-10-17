From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.chapterskip: Define `updateScript`
Date: Tue, 17 Oct 2023 13:21:09 +0000
Message-ID: <261642.patch.5b0420769ec0@nixpkgs.nixlore.dev>
In-Reply-To: <261642@nixpkgs.nixlore.dev>
References: <261642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261642/commits/5b0420769ec073fbb890ef57243bb4f837bdba0d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/chapterskip.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/chapterskip.nix b/pkgs/applications/video/mpv/scripts/chapterskip.nix
index c1dc87ea6802..c147da8d4598 100644
--- a/pkgs/applications/video/mpv/scripts/chapterskip.nix
+++ b/pkgs/applications/video/mpv/scripts/chapterskip.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, nix-update-script
 , stdenvNoCC }:
 
 stdenvNoCC.mkDerivation {
@@ -18,6 +19,10 @@ stdenvNoCC.mkDerivation {
   preferLocalBuild = true;
   installPhase = "install -Dt $out/share/mpv/scripts chapterskip.lua";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     homepage = "https://github.com/po5/chapterskip";
     platforms = platforms.all;
