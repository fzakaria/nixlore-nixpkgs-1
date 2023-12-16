From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] opsdroid: 0.25.0 -> 0.28.0
Date: Sat, 16 Dec 2023 23:55:29 +0000
Message-ID: <274848.patch.928e14c32425@nixpkgs.nixlore.dev>
In-Reply-To: <274848@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848/commits/928e14c3242563ca98008b8c0ea94621bbd49881
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opsdroid/opsdroid/releases/tag/v0.28.0
https://github.com/opsdroid/opsdroid/releases/tag/v0.27.0
https://github.com/opsdroid/opsdroid/releases/tag/v0.26.0

Added wrapt for database matrix support by default as a dependency.
---
 pkgs/applications/networking/opsdroid/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/opsdroid/default.nix b/pkgs/applications/networking/opsdroid/default.nix
index 45569fefb28f..d932e4faf411 100644
--- a/pkgs/applications/networking/opsdroid/default.nix
+++ b/pkgs/applications/networking/opsdroid/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "opsdroid";
-  version = "0.25.0";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "opsdroid";
     repo = "opsdroid";
     rev = "v${version}";
-    sha256 = "0f32jf2rds9543akysxinf3hsgzr0w880xwcrcm1r2r0nhp8b8s5";
+    hash = "sha256-PG//UOSPNTAW6Xs8rSWWmnoBAODHmh6Js/iOes/XSAs=";
   };
 
   disabled = !python3Packages.isPy3k;
@@ -21,7 +21,8 @@ python3Packages.buildPythonPackage rec {
     parse emoji puremagic yamale nbformat websockets pycron nbconvert
     aiohttp matrix-api-async aioredis aiosqlite arrow pyyaml motor regex
     mattermostdriver setuptools voluptuous ibm-watson tailer multidict
-    watchgod get-video-properties appdirs bitstring matrix-nio
+    watchgod get-video-properties appdirs bitstring matrix-nio wrapt
+    aiohttp-middlewares rich
   ] ++ matrix-nio.optional-dependencies.e2e;
 
   passthru.python = python3Packages.python;
