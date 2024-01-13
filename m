From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: fix libaribcaption inconsistency
Date: Sat, 13 Jan 2024 04:05:39 +0000
Message-ID: <280657.patch.f81cfab7c13f@nixpkgs.nixlore.dev>
In-Reply-To: <280657@nixpkgs.nixlore.dev>
References: <280657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280657/commits/f81cfab7c13fd9de8bf4b1c6eb1480026e9e4bf6
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg_6-full checks enabling libaribcaption against a version value of
6.1 sourced from a different scope than the derivation version of 6.0.1
  used in the overrideAttrs section.
---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 7109a5d6dfd1..408a7f4d2327 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -4,7 +4,9 @@
 , lib
 }:
 
-ffmpeg_6-full.overrideAttrs (old: rec {
+(ffmpeg_6-full.override{
+  withAribcaption = false; # FIXME remove when updating past version 6.1
+}).overrideAttrs (old: rec {
   pname = "jellyfin-ffmpeg";
   version = "6.0.1-1";
 
