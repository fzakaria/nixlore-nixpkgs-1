From: "Boris Pruessmann" <boris@pruessmann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctrtool: enable darwin platform
Date: Sat, 11 Jan 2025 21:25:07 +0000
Message-ID: <373040.patch.1d3d561383ed@nixpkgs.nixlore.dev>
In-Reply-To: <373040@nixpkgs.nixlore.dev>
References: <373040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373040/commits/1d3d561383edab5cc5639b89386cb10d820689df
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctrtool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ct/ctrtool/package.nix b/pkgs/by-name/ct/ctrtool/package.nix
index cbfed6b84754..0d0c545fd303 100644
--- a/pkgs/by-name/ct/ctrtool/package.nix
+++ b/pkgs/by-name/ct/ctrtool/package.nix
@@ -34,11 +34,11 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { rev-prefix = "ctrtool-v"; };
 
-  meta = with lib; {
-    license = licenses.mit;
+  meta = {
+    license = lib.licenses.mit;
     description = "Tool to extract data from a 3ds rom";
-    platforms = platforms.linux;
-    maintainers = [ maintainers.marius851000 ];
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ marius851000 ];
     mainProgram = "ctrtool";
   };
 
