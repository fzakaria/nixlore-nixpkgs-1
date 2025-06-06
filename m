From: "Dhruv Gramopadhye" <dgramopadhye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdcc: disable broken-on-darwin man pages output
Date: Fri, 06 Jun 2025 05:20:38 +0000
Message-ID: <414428.patch.f2ab6db9a3cd@nixpkgs.nixlore.dev>
In-Reply-To: <414428@nixpkgs.nixlore.dev>
References: <414428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414428/commits/f2ab6db9a3cd3c90ffd5f946ee4950b0660d4cbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is necessary to mitigate the man-page output for sdcc failing on systems with case-insensitive file systems.

This is caused by a regression in sdcc's own build scripts. Once the fix in sdcc is released, versions of sdcc with the fix can be built with man pages on darwin.

(cherry picked from commit c03708e5ffe14985c7a743b755707ba49256a05a)
---
 pkgs/by-name/sd/sdcc/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/sdcc/package.nix b/pkgs/by-name/sd/sdcc/package.nix
index d8361e04a744..78a452012c9b 100644
--- a/pkgs/by-name/sd/sdcc/package.nix
+++ b/pkgs/by-name/sd/sdcc/package.nix
@@ -39,11 +39,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1QMEN/tDa7HZOo29v7RrqqYGEzGPT7P1hx1ygV0e7YA=";
   };
 
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
+  # TODO: sdcc version 4.5.0 does not currently produce a man output.
+  # Until the fix to sdcc's makefiles is released, this workaround
+  # conditionally withholds the man output on darwin.
+  #
+  # sdcc's tracking issue:
+  # <https://sourceforge.net/p/sdcc/bugs/3848/>
+  outputs =
+    [
+      "out"
+      "doc"
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      "man"
+    ];
 
   enableParallelBuilding = true;
 
