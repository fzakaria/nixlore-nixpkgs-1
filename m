From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
Date: Tue, 19 Mar 2024 23:07:53 +0000
Message-ID: <297289.patch.1b7dc92d8840@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/1b7dc92d8840af5958a8dbd255727d9187116647
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/sdnotify-wrapper/default.nix    | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix b/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
index e86f6ab12679..cedc7b4207bd 100644
--- a/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
+++ b/pkgs/development/skaware-packages/sdnotify-wrapper/default.nix
@@ -1,8 +1,10 @@
 { stdenv, lib, runCommandCC, skawarePackages }:
 
-with skawarePackages;
-
 let
+  inherit (lib) licenses maintainers platforms;
+
+  inherit (skawarePackages) sdnotify-wrapper skalibs;
+
   # From https://skarnet.org/software/misc/sdnotify-wrapper.c,
   # which is unversioned.
   src = ./sdnotify-wrapper.c;
@@ -15,9 +17,9 @@ in runCommandCC "sdnotify-wrapper" {
      homepage = "https://skarnet.org/software/misc/sdnotify-wrapper.c";
      description = "Use systemd sd_notify without having to link against libsystemd";
      mainProgram = "sdnotify-wrapper";
-     platforms = lib.platforms.linux;
-     license = lib.licenses.isc;
-     maintainers = with lib.maintainers; [ Profpatsch ];
+     platforms = platforms.linux;
+     license = licenses.isc;
+     maintainers = with maintainers; [ Profpatsch ];
    };
 
 } ''
