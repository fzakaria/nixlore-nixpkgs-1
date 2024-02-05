From: "Serg" <reznov90210@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: add disable update patch
Date: Mon, 05 Feb 2024 11:31:02 +0000
Message-ID: <286477.patch.4677515b5e50@nixpkgs.nixlore.dev>
In-Reply-To: <286477@nixpkgs.nixlore.dev>
References: <286477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286477/commits/4677515b5e506b359ded1b85b96d7f625826a10f
X-GitHub-Login: Elserjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index e6865aedf2ac..ec93d9badec6 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -64,6 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
       patch = "revert_buggy_gtk3_change_in_12.1.patch";
       hash = "sha256-eqush3zXxypQUxtO5110GoOJ30F5LZcF8XIC/Y8/fgM=";
     })
+    # Disable update patch
+    (fetchDebianPatch {
+      pname = "freefilesync";
+      version = "13.3";
+      debianRevision = "1";
+      patch = "ffs_no_check_updates.patch";
+      hash = "sha256-lPyHpxhZz8BSnDI8QfAzKpKwVkp2jiF49RWjKNuZGII=";
+    })
   ];
 
   nativeBuildInputs = [
