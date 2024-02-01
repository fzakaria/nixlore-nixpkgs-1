From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] Implement xppen configuration persistence
Date: Thu, 01 Feb 2024 22:51:57 +0000
Message-ID: <285660.patch.be977f7b234d@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/be977f7b234dea38084ef5dedc9e3cc950bc90bc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix  | 13 +++++++++++++
 pkgs/by-name/xp/xppen/package.nix |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index e5f7d7d7d260..ecb4ecab1835 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -16,5 +16,18 @@ in
     ];
 
     services.udev.packages = [ cfg.package ];
+
+    system.activationScripts.xppen.text = with pkgs; ''
+      install -m 755 -d "/var/lib/pentablet/conf/xppen"
+
+      readarray -d "" files < <(find ${xppen-unwrapped}/usr/lib/pentablet/conf -type f -print0)
+
+      for file in "''${files[@]}"; do
+        file_new="/var''${file#${xppen-unwrapped + "/usr"}}"
+        if [ ! -f $file_new ]; then
+          install -m 666 "''$file" "''$file_new"
+        fi
+      done
+    '';
   };
 }
diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index 74a99b77be39..ecf03dd540e3 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -18,7 +18,7 @@ buildFHSEnv {
   ];
 
   extraBwrapArgs = [
-    "--ro-bind ${xppen-unwrapped}/usr/lib/pentablet /var/lib/pentablet"
+    "--ro-bind /var/lib/pentablet /var/lib/pentablet"
   ];
 
   extraBuildCommands = ''
