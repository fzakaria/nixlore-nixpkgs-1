From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xivlauncher-rb: Avoid adding additional uppercase letters to `pname`
Date: Sat, 30 Mar 2024 20:05:04 +0000
Message-ID: <300317.patch.eb2ca8408278@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317/commits/eb2ca840827817ad044ce0fd6d670b19d2a89e5e
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ash <ash@sorrel.sh>
---
 pkgs/by-name/xi/xivlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 70ff9120cf2c..36b6f9ace15b 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -21,7 +21,7 @@ let
   source = if useRbPatchedLauncher then rankynbass else goatcorp;
 in
   buildDotnetModule rec {
-    pname = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-RB"}";
+    pname = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-rb"}";
     version = source.version;
 
     src = fetchFromGitHub {
