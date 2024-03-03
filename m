From: "Ben Kaylor" <41012641+KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Update default.nix metadata
Date: Sun, 03 Mar 2024 04:01:44 +0000
Message-ID: <292946.patch.4f12bdaa348b@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/4f12bdaa348ba4772c3747eb5466e28d1ccac48f
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fflogs/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/fflogs/default.nix b/pkgs/games/fflogs/default.nix
index 1d3edbb38d37..a80e3f3f2c5d 100644
--- a/pkgs/games/fflogs/default.nix
+++ b/pkgs/games/fflogs/default.nix
@@ -1,10 +1,18 @@
 let
   version = "8.3.4";
-in { pkgs ? import <nixpkgs> {} }:
-pkgs.appimageTools.wrapType2 {
+in { lib, appimageTools, fetchurl }:
+appimageTools.wrapType2 {
   name = "fflogs";
-  src = pkgs.fetchurl {
+  src = fetchurl {
     url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
     sha256 = "uYV2uB0rjlzBJCtAknOPXHugA5JZVxToHICtZuNY/lE=";
   };
+
+  meta = with lib; {
+    homepage = "https://github.com/RPGLogs/Uploaders-fflogs";
+    description = "Log uploader for fflogs.com";
+    license = with licenses; free;
+    platforms = with platforms; unix;
+    maintainers = with maintainers; [ bkaylor ];
+  };
 }
