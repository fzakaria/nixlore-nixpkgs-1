From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dell-command-configure: fix missing include in wrapper
Date: Fri, 27 Dec 2024 02:44:14 +0000
Message-ID: <368471.patch.ed4bda45fed3@nixpkgs.nixlore.dev>
In-Reply-To: <368471@nixpkgs.nixlore.dev>
References: <368471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368471/commits/ed4bda45fed3c0c5958f551f59d3f14bc85315e5
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removes unused `rec`.
---
 pkgs/by-name/de/dell-command-configure/package.nix   | 2 +-
 pkgs/by-name/de/dell-command-configure/wrapper-lib.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dell-command-configure/package.nix b/pkgs/by-name/de/dell-command-configure/package.nix
index 52e79a25082e..d7df3dcf31ea 100644
--- a/pkgs/by-name/de/dell-command-configure/package.nix
+++ b/pkgs/by-name/de/dell-command-configure/package.nix
@@ -70,7 +70,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit version;
   pname = "dell-command-configure";
 
diff --git a/pkgs/by-name/de/dell-command-configure/wrapper-lib.c b/pkgs/by-name/de/dell-command-configure/wrapper-lib.c
index f93bcd58ab75..90ea786f727b 100755
--- a/pkgs/by-name/de/dell-command-configure/wrapper-lib.c
+++ b/pkgs/by-name/de/dell-command-configure/wrapper-lib.c
@@ -1,5 +1,6 @@
 #include <stdio.h>
 #include <string.h>
+#include <unistd.h>
 
 static const char from[] =  "/usr/lib/ext/dell/omreg.cfg";
 static const char to[] = "@to@";
