From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] Update nixos/modules/programs/xppen.nix
Date: Thu, 01 Feb 2024 22:52:01 +0000
Message-ID: <285660.patch.bebe46585ff0@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/bebe46585ff01f79dba548e9b3ebd5b99c2591e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: MinerSebas <66798382+MinerSebas@users.noreply.github.com>
---
 nixos/modules/programs/xppen.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index f40fabdfa277..5ed339dac949 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -22,10 +22,10 @@ in
     system.activationScripts.xppen.text = with pkgs; ''
       install -m 755 -d "/var/lib/pentablet/conf/xppen"
 
-      readarray -d "" files < <(find ${xppen}/usr/lib/pentablet/conf -type f -print0)
+      readarray -d "" files < <(find ${cfg.package}/usr/lib/pentablet/conf -type f -print0)
 
       for file in "''${files[@]}"; do
-        file_new="/var''${file#${xppen + "/usr"}}"
+        file_new="/var''${file#${cfg.package + "/usr"}}"
         if [ ! -f $file_new ]; then
           install -m 666 "''$file" "''$file_new"
         fi
