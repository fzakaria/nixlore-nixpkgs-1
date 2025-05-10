From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mycorrhiza: modernize
Date: Sat, 10 May 2025 08:49:42 +0000
Message-ID: <405826.patch.52aa41e553c5@nixpkgs.nixlore.dev>
In-Reply-To: <405826@nixpkgs.nixlore.dev>
References: <405826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405826/commits/52aa41e553c5844a4c22e0aa7d3df7dde4867f44
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by using finalAttrs and removing with lib from meta
---
 pkgs/by-name/my/mycorrhiza/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/my/mycorrhiza/package.nix b/pkgs/by-name/my/mycorrhiza/package.nix
index 56196d09e8db..a688562270d4 100644
--- a/pkgs/by-name/my/mycorrhiza/package.nix
+++ b/pkgs/by-name/my/mycorrhiza/package.nix
@@ -6,14 +6,14 @@
   git,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mycorrhiza";
   version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "bouncepaw";
     repo = "mycorrhiza";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-Cgf2YtAatfKWxhe4xAqNRB4ktsGs3ONi5XqbjcZwzTw=";
   };
 
@@ -28,12 +28,12 @@ buildGoModule rec {
       --prefix PATH : ${lib.makeBinPath [ git ]}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Filesystem and git-based wiki engine written in Go using mycomarkup as its primary markup language";
     homepage = "https://github.com/bouncepaw/mycorrhiza";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ chekoopa ];
-    platforms = with platforms; linux ++ darwin;
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ chekoopa ];
+    platforms = lib.platforms.unix;
     mainProgram = "mycorrhiza";
   };
-}
+})
