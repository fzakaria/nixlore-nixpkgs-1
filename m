From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac: Fix RiscV cross-compile
Date: Sun, 04 May 2025 15:12:13 +0000
Message-ID: <404134.patch.754e18ec17c7@nixpkgs.nixlore.dev>
In-Reply-To: <404134@nixpkgs.nixlore.dev>
References: <404134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404134/commits/754e18ec17c7c4b64c22389b73cfa853a7effc63
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 7c5bd5c6fc44..6c8d0f30d534 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -23,13 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    pandoc
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      doxygen
+      graphviz
+      pkg-config
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isRiscV) [
+      # Pandoc fails to cross-compile to RiscV
+      pandoc
+    ];
 
   buildInputs = [ libogg ];
 
