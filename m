From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hackneyed: remove usages of with lib;
Date: Sat, 31 May 2025 09:47:42 +0000
Message-ID: <412632.patch.e111280e04ed@nixpkgs.nixlore.dev>
In-Reply-To: <412632@nixpkgs.nixlore.dev>
References: <412632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412632/commits/e111280e04ed6639dbd712e2da967d4f26280af6
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hackneyed/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hackneyed/package.nix b/pkgs/by-name/ha/hackneyed/package.nix
index 886f68e6ccf6..d52b123f6480 100644
--- a/pkgs/by-name/ha/hackneyed/package.nix
+++ b/pkgs/by-name/ha/hackneyed/package.nix
@@ -53,11 +53,11 @@ stdenvNoCC.mkDerivation rec {
         --replace 'inkscape-version: $(INKSCAPE)' 'inkscape-version:'
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/Enthymeme/hackneyed-x11-cursors";
     description = "Scalable cursor theme that resembles Windows 3.x/NT 3.x cursors";
-    platforms = platforms.all;
-    license = licenses.mit;
-    maintainers = with maintainers; [ somasis ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ somasis ];
   };
 }
