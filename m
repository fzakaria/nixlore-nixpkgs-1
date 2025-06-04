From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] code-cursor: specify linux platforms explicitly
Date: Wed, 04 Jun 2025 04:04:19 +0000
Message-ID: <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785/commits/5cfcf8915266dd68e7b5d17aedab212fa1c6e1ec
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/co/code-cursor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 8d00f27908a8..ec80caef8762 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -86,7 +86,10 @@ in
       aspauldingcode
       prince213
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ] ++ lib.platforms.darwin;
     mainProgram = "cursor";
   };
 }).overrideAttrs
