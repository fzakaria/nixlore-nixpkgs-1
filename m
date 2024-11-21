From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: allow darwin builds
Date: Thu, 21 Nov 2024 13:26:06 +0000
Message-ID: <357903.patch.6f88eaab1bc2@nixpkgs.nixlore.dev>
In-Reply-To: <357903@nixpkgs.nixlore.dev>
References: <357903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357903/commits/6f88eaab1bc294ce147608a9b5043a275b8c6c56
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index ac1b59a4f289..c8064a6310d0 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -125,6 +125,8 @@ python3Packages.buildPythonApplication {
     responses
   ] ++ pluginWrapperBins;
 
+  __darwinAllowLocalNetworking = true;
+
   disabledTestPaths = lib.flatten (attrValues (lib.mapAttrs (_: v: v.testPaths) disabledPlugins));
   inherit disabledTests;
 
@@ -173,7 +175,7 @@ EOF
     homepage = "https://beets.io";
     license = licenses.mit;
     maintainers = with maintainers; [ aszlig doronbehar lovesegfault pjones ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "beet";
   };
 }
