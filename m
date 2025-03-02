From: "Phani Rithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sesh: fix version
Date: Sun, 02 Mar 2025 17:02:34 +0000
Message-ID: <386428.patch.4c4b03600ad2@nixpkgs.nixlore.dev>
In-Reply-To: <386428@nixpkgs.nixlore.dev>
References: <386428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386428/commits/4c4b03600ad20ee101b15862fac27498ff974719
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index a7952df4a033..cf48aa435864 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -16,14 +16,18 @@ buildGoModule rec {
 
   vendorHash = "sha256-3wNp1meUoUFPa2CEgKjuWcu4I6sxta3FPFvCb9QMQhQ=";
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
 
   meta = {
+    changelog = "https://github.com/joshmedeski/sesh/releases/tag/${src.rev}";
     description = "Smart session manager for the terminal";
     homepage = "https://github.com/joshmedeski/sesh";
-    changelog = "https://github.com/joshmedeski/sesh/releases/tag/${src.rev}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gwg313 ];
     mainProgram = "sesh";
+    maintainers = with lib.maintainers; [ gwg313 ];
   };
 }
