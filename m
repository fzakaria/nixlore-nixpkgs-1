From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] androidenv: compose-android-packages: remove null synonym to if-supported
Date: Wed, 05 Feb 2025 08:21:54 +0000
Message-ID: <379534.patch.b6411fbf2814@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/b6411fbf281422af105fb86eca5aed1de070bb86
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/compose-android-packages.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 59c6cbaed054..5cb361afca2d 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -244,14 +244,14 @@ let
       true
     else if check == false then
       false
-    else if check == null || check == "if-supported" then
+    else if check == "if-supported" then
       let
         hasSrc =
           package: package.src != null && (builtins.isList package.src -> builtins.length package.src > 0);
       in
       packages != [ ] && lib.all hasSrc packages
     else
-      throw "Invalid argument ${toString check}; use true, false, or null/if-supported";
+      throw "Invalid argument ${toString check}; use true, false, or if-supported";
 
   # Function that automatically links all plugins for which multiple versions can coexist
   linkPlugins =
