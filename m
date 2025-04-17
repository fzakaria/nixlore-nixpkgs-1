From: "Jayadeep KM" <kmjayadeep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: fix update.sh script according to new structure
Date: Thu, 17 Apr 2025 11:31:31 +0000
Message-ID: <399444.patch.007cdb4fc948@nixpkgs.nixlore.dev>
In-Reply-To: <399444@nixpkgs.nixlore.dev>
References: <399444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399444/commits/007cdb4fc94822ece06d569258511ad8fa8e692d
X-GitHub-Login: kmjayadeep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jayadeep KM <kmjayadeep@gmail.com>
---
 pkgs/by-name/co/coder/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coder/update.sh b/pkgs/by-name/co/coder/update.sh
index 60e9a97af221..6c12ef73b191 100755
--- a/pkgs/by-name/co/coder/update.sh
+++ b/pkgs/by-name/co/coder/update.sh
@@ -23,7 +23,7 @@ update_version_and_hashes() {
     # Update version number, using '#' as delimiter
     sed -i "/${channel} = {/,/};/{
         s#^\(\s*\)version = .*#\1version = \"$version\";#
-    }" ./default.nix
+    }" ./package.nix
 
     # Update hashes for each architecture
     for ARCH in "${!ARCHS[@]}"; do
@@ -37,7 +37,7 @@ update_version_and_hashes() {
         # Update the Nix file with the new hash, using '#' as delimiter and preserving indentation
         sed -i "/${channel} = {/,/};/{
             s#^\(\s*\)${ARCH} = .*#\1${ARCH} = \"${SRI_HASH}\";#
-        }" ./default.nix
+        }" ./package.nix
     done
 }
 
