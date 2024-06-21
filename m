From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catnip-gtk4: parallelise
Date: Fri, 21 Jun 2024 03:45:14 +0000
Message-ID: <321411.patch.d124983dd63a@nixpkgs.nixlore.dev>
In-Reply-To: <321411@nixpkgs.nixlore.dev>
References: <321411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321411/commits/d124983dd63ad58f7daf28621c2eec539039cbe9
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/catnip-gtk4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/audio/catnip-gtk4/default.nix b/pkgs/tools/audio/catnip-gtk4/default.nix
index da677d71bc03..a0c5f84b3f12 100644
--- a/pkgs/tools/audio/catnip-gtk4/default.nix
+++ b/pkgs/tools/audio/catnip-gtk4/default.nix
@@ -34,6 +34,8 @@ buildGoModule {
 
   ldflags = [ "-s" "-w" ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "GTK4 frontend for catnip";
     homepage = "https://github.com/diamondburned/catnip-gtk4";
