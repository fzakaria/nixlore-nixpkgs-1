From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dive: patch fix scrolling
Date: Wed, 15 May 2024 10:23:08 +0000
Message-ID: <311901.patch.4a1a58245866@nixpkgs.nixlore.dev>
In-Reply-To: <311901@nixpkgs.nixlore.dev>
References: <311901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311901/commits/4a1a58245866d9eb6c9e00d4320d205c77f53efb
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dive/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/dive/default.nix b/pkgs/development/tools/dive/default.nix
index 299be547ce27..cfa8ecb5bc6b 100644
--- a/pkgs/development/tools/dive/default.nix
+++ b/pkgs/development/tools/dive/default.nix
@@ -27,15 +27,22 @@ buildGoModule rec {
   buildInputs = lib.optionals stdenv.isLinux [ btrfs-progs gpgme lvm2 ];
 
   patches = [
+    # fix scrolling
+    # See https://github.com/wagoodman/dive/pull/447
+    (fetchpatch {
+      name = "fix-scrolling.patch";
+      url = "https://github.com/wagoodman/dive/pull/473/commits/a885fa6e68b3763d52de20603ee1b9cd8949276f.patch";
+      hash = "sha256-6gTWfyvK19xDqc7Ah33ewgz/WQRcQHLYwerrwUtRpJc=";
+    })
     (fetchpatch {
       name = "add-scrolling-layers.patch";
-      url = "https://github.com/wagoodman/dive/pull/478/commits/b7da0f90880ce5e9d3bc2d0f269aadac6ee63c49.patch";
+      url = "https://github.com/wagoodman/dive/pull/473/commits/840653158e235bdd59b4c4621cf282ce6499c714.patch";
       hash = "sha256-dYqg5JpWKOzy3hVjIVCHA2vmKCtCgc8W+oHEzuGpyxc=";
     })
     (fetchpatch {
       name = "fix-render-update.patch";
-      url = "https://github.com/wagoodman/dive/pull/478/commits/326fb0d8c9094ac068a29fecd4f103783199392c.patch";
-      hash = "sha256-NC74MqHVChv/Z5hHX8ds3FI+tC+yyBpXvZKSFG3RyC0=";
+      url = "https://github.com/wagoodman/dive/pull/473/commits/36177a9154eebe9e3ae9461a9e6f6b368f7974e1.patch";
+      hash = "sha256-rSeEYxUaYlEZGv+NWYK+nATBYS4P2swqjC3HimHyqNI=";
     })
   ];
 
