From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: disable autoPatchelf on $debug
Date: Sun, 20 Apr 2025 15:09:29 +0000
Message-ID: <400347.patch.e32a27edc351@nixpkgs.nixlore.dev>
In-Reply-To: <400347@nixpkgs.nixlore.dev>
References: <400347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400347/commits/e32a27edc351e188df549efdcee3ca11bdb4af28
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #399818
---
 pkgs/development/tools/godot/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index dea54a9fd638..bab845d6af5d 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -241,6 +241,14 @@ let
         runHook post Install
       '';
 
+    # patching $debug can crash patchelf
+    # (https://github.com/NixOS/patchelf/issues/373), so explicitly patch $out
+    dontAutoPatchelf = true;
+
+    postFixup = ''
+      autoPatchelf "$out"
+    '';
+
     passthru = {
       tests =
         let
