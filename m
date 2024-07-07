From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvswitch: fix update script
Date: Sun, 07 Jul 2024 13:02:28 +0000
Message-ID: <325259.patch.52dae736cf00@nixpkgs.nixlore.dev>
In-Reply-To: <325259@nixpkgs.nixlore.dev>
References: <325259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325259/commits/52dae736cf00ac2d6f9f52d73890555fc3fe1aef
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/update.nu | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvswitch/update.nu b/pkgs/by-name/op/openvswitch/update.nu
index 60e462f4625e..53f81db2960a 100755
--- a/pkgs/by-name/op/openvswitch/update.nu
+++ b/pkgs/by-name/op/openvswitch/update.nu
@@ -11,7 +11,7 @@ def main [--lts = false, --regex: string] {
     if $lts {
       update-source-version openvswitch-lts $latest_tag $"--file=(pwd)/pkgs/by-name/op/openvswitch/lts.nix"
     } else {
-      update-source-version openvswitch $latest_tag $"--file=(pwd)/pkgs/by-name/op/openvswitch/default.nix"
+      update-source-version openvswitch $latest_tag $"--file=(pwd)/pkgs/by-name/op/openvswitch/package.nix"
     }
   }
 
