From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] godot: add bin/godot symlink
Date: Tue, 04 Mar 2025 15:13:21 +0000
Message-ID: <387031.patch.24fcfa457aa1@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031/commits/24fcfa457aa1071ce9df35d7c8cc41728c6aa3d8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 3368dd1d819b..fee03b1c159d 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -235,7 +235,8 @@ let
           }"
       ''
       + ''
-        runHook postInstall
+        ln -s godot4${suffix} "$out"/bin/godot
+        runHook post Install
       '';
 
     passthru = {
