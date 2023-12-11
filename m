From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 4.1.4 -> 4.1.7
Date: Mon, 11 Dec 2023 20:56:29 +0000
Message-ID: <273638.patch.f0fcbad54cc5@nixpkgs.nixlore.dev>
In-Reply-To: <273638@nixpkgs.nixlore.dev>
References: <273638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273638/commits/f0fcbad54cc50681fea984cef680a148953d2fe4
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bunch of security issues.

https://moodledev.io/general/releases/4.1/4.1.7
https://moodledev.io/general/releases/4.1/4.1.6
https://moodledev.io/general/releases/4.1/4.1.5
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 0ab0d0f7db29..d969ccc03783 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, writeText, plugins ? [ ], nixosTests }:
 
 let
-  version = "4.1.4";
+  version = "4.1.7";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -15,7 +15,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-mfJV5KHOG401N8gHFWYygsRRVnlWyn0SojD1H5KAvPQ=";
+    hash = "sha256-jJEEZdZrE3hlZ5rgKf8pyifvvvGOhPjOZeOVYiMvGZw=";
   };
 
   phpConfig = writeText "config.php" ''
