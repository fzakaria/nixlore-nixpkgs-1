From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simplescreenrecorder: fix update script
Date: Thu, 12 Dec 2024 17:50:54 +0000
Message-ID: <364669.patch.ecf1a326b8ed@nixpkgs.nixlore.dev>
In-Reply-To: <364669@nixpkgs.nixlore.dev>
References: <364669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364669/commits/ecf1a326b8ed0d6abf91585a26d6d037c900f671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/simplescreenrecorder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index c979752948d0..170fc7284321 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -20,7 +20,7 @@
   qttools,
   cmake,
   ninja,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 
 mkDerivation {
@@ -70,7 +70,7 @@ mkDerivation {
     qtx11extras
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
     description = "Screen recorder for Linux";
