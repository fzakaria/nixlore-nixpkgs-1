From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: mark cross as broken
Date: Wed, 04 Jun 2025 08:23:13 +0000
Message-ID: <413838.patch.301880e89d66@nixpkgs.nixlore.dev>
In-Reply-To: <413838@nixpkgs.nixlore.dev>
References: <413838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413838/commits/301880e89d666847746985507b72e4a2cf837076
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lighthouse/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
index c024b07db1ab..81b73c29ef06 100644
--- a/pkgs/by-name/li/lighthouse/package.nix
+++ b/pkgs/by-name/li/lighthouse/package.nix
@@ -141,6 +141,8 @@ rustPlatform.buildRustPackage rec {
       pmw
     ];
     mainProgram = "lighthouse";
-    broken = stdenv.hostPlatform.isDarwin;
+    # can't compile build script with host libraries
+    broken =
+      stdenv.hostPlatform.isDarwin || !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
   };
 }
