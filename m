From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kappanhang: remove use of with lib;
Date: Fri, 14 Feb 2025 11:55:29 +0000
Message-ID: <382022.patch.827ae76e186a@nixpkgs.nixlore.dev>
In-Reply-To: <382022@nixpkgs.nixlore.dev>
References: <382022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382022/commits/827ae76e186a0ed1243435a88162b42627c061eb
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kappanhang/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kappanhang/package.nix b/pkgs/by-name/ka/kappanhang/package.nix
index 8429279cafcd..a397ebbce694 100644
--- a/pkgs/by-name/ka/kappanhang/package.nix
+++ b/pkgs/by-name/ka/kappanhang/package.nix
@@ -22,12 +22,12 @@ buildGoModule rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pulseaudio ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/nonoo/kappanhang";
     description = "Remote control for Icom radio transceivers";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mvs ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mvs ];
     mainProgram = "kappanhang";
   };
 }
