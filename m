From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deck: add passthru.updateScript
Date: Sat, 28 Sep 2024 13:22:51 +0000
Message-ID: <345095.patch.41296abb5b66@nixpkgs.nixlore.dev>
In-Reply-To: <345095@nixpkgs.nixlore.dev>
References: <345095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345095/commits/41296abb5b664237daa0d58d6ae568641632ad03
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index 9abb882c9bf3..add6791acd38 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -3,6 +3,7 @@
   lib,
   installShellFiles,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -12,7 +13,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "Kong";
     repo = "deck";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-qLWDZEYO/0as2+4OM6/FAJcN+vnRBrcx59uHRkougLQ=";
   };
 
@@ -35,11 +36,13 @@ buildGoModule rec {
       --zsh <($out/bin/deck completion zsh)
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Configuration management and drift detection tool for Kong";
     homepage = "https://github.com/Kong/deck";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     mainProgram = "deck";
-    maintainers = with maintainers; [ liyangau ];
+    maintainers = with lib.maintainers; [ liyangau ];
   };
 }
