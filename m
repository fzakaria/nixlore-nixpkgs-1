From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 4.4.3 -> 4.4.4
Date: Tue, 10 Dec 2024 19:56:53 +0000
Message-ID: <364016.patch.2523c499cab7@nixpkgs.nixlore.dev>
In-Reply-To: <364016@nixpkgs.nixlore.dev>
References: <364016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364016/commits/2523c499cab7c86fafc71997067e112a7acd95a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-48901, CVE-2024-48900, CVE-2024-48899, CVE-2024-48898, CVE-2024-48897, CVE-2024-48896.

Release notes:
https://moodledev.io/general/releases/4.4/4.4.4

(cherry picked from commit 2ecf39cb209c2ffd8409b6868db457a8293a56cf)
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index fb24592e1625..c1fdf27b7a60 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, writeText, plugins ? [ ], nixosTests }:
 
 let
-  version = "4.4.3";
+  version = "4.4.4";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -15,7 +15,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-SFysVBGGJKQFzm3pV25+wHaF7R1trqAOFQ1BLBTIzWk=";
+    hash = "sha256-9ZMQvv0fL6JwUD5ZJnzfzZkiGOfOV9zMc0hX3PKttBw=";
   };
 
   phpConfig = writeText "config.php" ''
