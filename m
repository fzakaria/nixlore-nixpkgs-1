From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Finished Stable branch, rec problem is solved to my knowledge.
Date: Sun, 13 Oct 2024 10:21:28 +0000
Message-ID: <348231.patch.af26643935e9@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/af26643935e91c6bc01d18d403d880d3936d0b83
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index b7d93680be51..c986c8c3d434 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fndov";
     repo = "nixedit";
-    rev = "d5fd24439917b0359529aee7d29da85f20608877";
-    hash = "sha256-Xp7hMDjPuQyBZ535RHq5fI2r9iIeD8uC5LhHB+CB5sA=";
+    rev = "stable";
+    hash = "sha256-XLzaQm8tpAZxvwjRW6eIJkmtv7LNHDAFUK82hj1VUYY=";
   };
 
   nativeBuildInputs = [
@@ -42,10 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir -p $out/bin
 
-    # Copy the scripts
-    cp src/nixedit.sh $out/bin/nixedit
+    # Move the script
+    mv src/nixedit.sh $out/bin/nixedit
 
-    # Ensure they are executable
+    # Ensure it is executable
     chmod +x $out/bin/nixedit
 
     # Wrap nixedit to include the necessary dependencies in PATH
