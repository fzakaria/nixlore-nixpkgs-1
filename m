From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prusa-slicer: force cmake-based z3 [25.05 only]
Date: Thu, 19 Jun 2025 13:48:34 +0000
Message-ID: <418163.patch.2873a3aef1be@nixpkgs.nixlore.dev>
In-Reply-To: <418163@nixpkgs.nixlore.dev>
References: <418163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418163/commits/2873a3aef1be42f86848e4a00c2c2c4671b8c005
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index bfa2aee3f7d6..a073f0e0c809 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
       heatshrink
       catch2_3
       webkitgtk_4_1
-      z3
+      (z3.override { useCmakeBuild = true; })
     ]
     ++ lib.optionals withSystemd [
       systemd
