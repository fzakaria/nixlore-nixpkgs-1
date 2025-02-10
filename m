From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rainbow-delimiters-nvim: unstable-2025-01-12 -> 0.8.0
Date: Mon, 10 Feb 2025 18:33:24 +0000
Message-ID: <380966.patch.a0dcd39cded8@nixpkgs.nixlore.dev>
In-Reply-To: <380966@nixpkgs.nixlore.dev>
References: <380966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380966/commits/a0dcd39cded84dff6ce51be25247df33ecaf6529
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also changed to use the github mirror
---
 .../rainbow-delimiters-nvim/default.nix             | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
index 1e921dde3288..8b98b7c1beb0 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
@@ -1,18 +1,21 @@
 {
   lib,
   vimUtils,
-  fetchFromGitLab,
+  fetchFromGitHub,
   nix-update-script,
 }:
+let
+  version = "0.8.0";
+in
 vimUtils.buildVimPlugin {
   pname = "rainbow-delimiters.nvim";
-  version = "unstable-2025-01-12";
+  inherit version;
 
-  src = fetchFromGitLab {
+  src = fetchFromGitHub {
     owner = "HiPhish";
     repo = "rainbow-delimiters.nvim";
-    rev = "85b80abaa09cbbc039e3095b2f515b3cf8cadd11";
-    hash = "sha256-zWHXYs3XdnoszqOFY3hA2L5mNn1a44OAeKv3lL3EMEw=";
+    tag = "v${version}";
+    hash = "sha256-40NE1+BFG6OPcHKGejfltuTANB/GTIPn1BfvAB55t9Q=";
   };
 
   nvimSkipModule = [
