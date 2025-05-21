From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: Minor fixes to .desktop file
Date: Wed, 21 May 2025 06:59:40 +0000
Message-ID: <409311.patch.6782628b427f@nixpkgs.nixlore.dev>
In-Reply-To: <409311@nixpkgs.nixlore.dev>
References: <409311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409311/commits/6782628b427fef4282e6261f9afcc5bc6632463b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed to `anytype.desktop` to stay consistent with the Wayland
application ID and added support for the custom URL scheme handler.

(cherry picked from commit d02c917a25995943a6540453e5f4702feee0913e)
---
 pkgs/by-name/an/anytype/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 014f7cb9aaef..98d1511c80f9 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -100,11 +100,12 @@ buildNpmPackage {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "Anytype";
+      name = "anytype";
       exec = "anytype";
       icon = "anytype";
       desktopName = "Anytype";
       comment = description;
+      mimeTypes = [ "x-scheme-handler/anytype" ];
       categories = [
         "Utility"
         "Office"
