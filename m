From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/48] glibcLocales: move to env
Date: Fri, 27 Oct 2023 11:33:54 +0000
Message-ID: <263773.patch.cbbe29dfa124@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/cbbe29dfa124bc40b7b6010c70bcaad51eeabd6c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/locales.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index eddeb5e3ec4b..035750e8168d 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -19,11 +19,9 @@
 
   outputs = [ "out" ];
 
-  LOCALEDEF_FLAGS = [
-    (if stdenv.hostPlatform.isLittleEndian
+  env.LOCALEDEF_FLAGS = if stdenv.hostPlatform.isLittleEndian
     then "--little-endian"
-    else "--big-endian")
-  ];
+    else "--big-endian";
 
   preBuild = (previousAttrs.preBuild or "") + ''
       # Awful hack: `localedef' doesn't allow the path to `locale-archive'
