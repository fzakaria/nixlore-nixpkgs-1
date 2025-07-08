From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-utils: use hostname per system indirection
Date: Tue, 08 Jul 2025 22:34:21 +0000
Message-ID: <423643.patch.9b504cfe4b79@nixpkgs.nixlore.dev>
In-Reply-To: <423643@nixpkgs.nixlore.dev>
References: <423643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423643/commits/9b504cfe4b7951b231feb2224dc7ab6766f20316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build on darwin.
---
 pkgs/by-name/xd/xdg-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 0b26dfd1b128..9c7119cf87b5 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -21,7 +21,7 @@
   glib,
   gnugrep,
   gnused,
-  hostname-debian,
+  hostname,
   jq,
   procps,
   which,
@@ -166,7 +166,7 @@ let
       scripts = [ "bin/xdg-open" ];
       interpreter = "${bash}/bin/bash";
       inputs = commonDeps ++ [
-        hostname-debian
+        hostname
         glib.bin
         "${placeholder "out"}/bin"
       ];
@@ -206,7 +206,7 @@ let
       scripts = [ "bin/xdg-screensaver" ];
       interpreter = "${bash}/bin/bash";
       inputs = commonDeps ++ [
-        hostname-debian
+        hostname
         perl
         procps
       ];
