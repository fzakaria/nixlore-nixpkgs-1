From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone-marathon: disable nixpkgs-update
Date: Tue, 21 May 2024 14:09:45 +0000
Message-ID: <313410.patch.97b5d04b8fcd@nixpkgs.nixlore.dev>
In-Reply-To: <313410@nixpkgs.nixlore.dev>
References: <313410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313410/commits/97b5d04b8fcd3239748a8b28310555a25a02d271
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every Alephone release updates the version of the game data
regardless if the data changes.

close #313365
close #313366
close #313367
---
 pkgs/by-name/al/alephone-durandal/package.nix | 1 +
 pkgs/by-name/al/alephone-infinity/package.nix | 1 +
 pkgs/by-name/al/alephone-marathon/package.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alephone-durandal/package.nix b/pkgs/by-name/al/alephone-durandal/package.nix
index b1bd2da8c8a3..6f49e76ad43f 100644
--- a/pkgs/by-name/al/alephone-durandal/package.nix
+++ b/pkgs/by-name/al/alephone-durandal/package.nix
@@ -6,6 +6,7 @@ alephone.makeWrapper rec {
   version = "20240510";
   icon = alephone.icons + "/marathon2.png";
 
+  # nixpkgs-update: no auto update
   zip = fetchurl {
     url =
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/Marathon2-${version}-Data.zip";
diff --git a/pkgs/by-name/al/alephone-infinity/package.nix b/pkgs/by-name/al/alephone-infinity/package.nix
index d2ba3968f595..2b8d0b92ab45 100644
--- a/pkgs/by-name/al/alephone-infinity/package.nix
+++ b/pkgs/by-name/al/alephone-infinity/package.nix
@@ -6,6 +6,7 @@ alephone.makeWrapper rec {
   version = "20240510";
   icon = alephone.icons + "/marathon-infinity.png";
 
+  # nixpkgs-update: no auto update
   zip = fetchurl {
     url =
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/MarathonInfinity-${version}-Data.zip";
diff --git a/pkgs/by-name/al/alephone-marathon/package.nix b/pkgs/by-name/al/alephone-marathon/package.nix
index 4710d47090d5..928fe4f6ce84 100644
--- a/pkgs/by-name/al/alephone-marathon/package.nix
+++ b/pkgs/by-name/al/alephone-marathon/package.nix
@@ -6,6 +6,7 @@ alephone.makeWrapper rec {
   version = "20240510";
   icon = alephone.icons + "/marathon.png";
 
+  # nixpkgs-update: no auto update
   zip = fetchurl {
     url =
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/Marathon-${version}-Data.zip";
