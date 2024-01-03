From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock-minimal: add passthru.updateScript
Date: Wed, 03 Jan 2024 10:59:59 +0000
Message-ID: <278465.patch.b477edb86bef@nixpkgs.nixlore.dev>
In-Reply-To: <278465@nixpkgs.nixlore.dev>
References: <278465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278465/commits/b477edb86bef55c24673f6a54fa318e671b578cd
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
index f7f8049cbba3..9bf3ea8ea321 100644
--- a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
@@ -2,6 +2,7 @@
 , buildLua
 , fetchFromGitea
 , curl
+, nix-update-script
 }:
 
 buildLua {
@@ -22,6 +23,10 @@ buildLua {
       --replace "curl" "${lib.getExe curl}"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = ["--version=branch"];
+  };
+
   meta = with lib; {
     description = "A minimal script to skip sponsored segments of YouTube videos";
     homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
