From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: remove accidentally lost check
Date: Sun, 29 Sep 2024 09:15:55 +0000
Message-ID: <345254.patch.2f204572c6bd@nixpkgs.nixlore.dev>
In-Reply-To: <345254@nixpkgs.nixlore.dev>
References: <345254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345254/commits/2f204572c6bdb1272b6ecd9b9de8c5b1551dd292
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not set version to .git. when we don't know the commit.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 023bdde5b90d..c5bc19f82980 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -564,7 +564,9 @@ getVersion() {
         fi
     fi
 
-    echo ".git.$rev"
+    if [ -n "$rev" ]; then
+        echo ".git.$rev"
+    fi
 }
 
 
