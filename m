From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uhdm: 1.83 -> 1.84-unstable-2024-10-06
Date: Sun, 10 Nov 2024 19:23:03 +0000
Message-ID: <355048.patch.1fd4bec599ea@nixpkgs.nixlore.dev>
In-Reply-To: <355048@nixpkgs.nixlore.dev>
References: <355048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355048/commits/1fd4bec599ea1eee1b6057c7c7fb1b31d4fba223
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index eb078d482732..6aacb200b81e 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,13 +11,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "UHDM";
   # When updating this package, also consider updating science/logic/surelog
-  version = "1.83";
+  version = "1.84-unstable-2024-10-06";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-va8qAzsg589C6rLmG1uIMDr4X30qpBgRO1ZVKdEs5ok=";
+    # After we're back on a stable tag, use v${finalAttrs.version}
+    rev = "857f68de3ce5b6f919f3a0f489c93072751b1578";
+    hash = "sha256-qHcRncsvMiSJji+JLOlfQ87+pfKg+zvlqMTXKpImvTM=";
     fetchSubmodules = false;  # we use all dependencies from nix
   };
 
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Universal Hardware Data Model";
     homepage = "https://github.com/chipsalliance/UHDM";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matthuszagh ];
+    maintainers = with lib.maintainers; [ matthuszagh hzeller ];
     platforms = lib.platforms.all;
   };
 })
