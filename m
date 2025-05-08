From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.macos: add updateScript
Date: Thu, 08 May 2025 02:49:56 +0000
Message-ID: <405119.patch.36459b8fe14e@nixpkgs.nixlore.dev>
In-Reply-To: <405119@nixpkgs.nixlore.dev>
References: <405119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405119/commits/36459b8fe14e44b9f49047198864f860c0177207
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/macos.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/fish/plugins/macos.nix b/pkgs/shells/fish/plugins/macos.nix
index efbbbc8bb81f..0ab5d06e5123 100644
--- a/pkgs/shells/fish/plugins/macos.nix
+++ b/pkgs/shells/fish/plugins/macos.nix
@@ -2,6 +2,7 @@
   lib,
   buildFishPlugin,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildFishPlugin rec {
@@ -15,6 +16,8 @@ buildFishPlugin rec {
     hash = "sha256-E5HfcGEP5YnUXY50eSPPtLxXL9N7nDInlAw91dNehhc=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "MacOS functions for Fish";
     homepage = "https://github.com/halostatue/fish-macos";
