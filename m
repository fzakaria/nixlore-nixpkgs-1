From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] code-cursor: specify linux platforms explicitly
Date: Wed, 25 Jun 2025 15:32:59 +0000
Message-ID: <419928.patch.dacfb4adc0b4@nixpkgs.nixlore.dev>
In-Reply-To: <419928@nixpkgs.nixlore.dev>
References: <419928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419928/commits/dacfb4adc0b4ffbd86515d409f6fa3ccb23220cb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
(cherry picked from commit 0f4dd70e9d37dae1736ae9d10d5f78b299e49b2c)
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
