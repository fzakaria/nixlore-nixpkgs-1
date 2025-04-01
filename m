From: "supinie" <86788874+supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] briar-desktop: 0.6.0 -> 0.6.3
Date: Tue, 01 Apr 2025 11:48:24 +0000
Message-ID: <395152.patch.a8e2d76b98a9@nixpkgs.nixlore.dev>
In-Reply-To: <395152@nixpkgs.nixlore.dev>
References: <395152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395152/commits/a8e2d76b98a94b66e04640abfbcc71bb4d36c2dd
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/briar-desktop/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index 55c5bcedce10..258f25b4abd9 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -9,6 +9,7 @@
   p7zip,
   bash,
   writeScript,
+  libGL,
 }:
 let
 
@@ -20,11 +21,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "briar-desktop";
-  version = "0.6.0-beta";
+  version = "0.6.3-beta";
 
   src = fetchurl {
     url = "https://desktop.briarproject.org/jars/linux/${version}/briar-desktop-linux-${version}.jar";
-    hash = "sha256-ITlg2THQwP91nVxHhLfXPBtC4e3EU9V7D/15XqWC7FE=";
+    hash = "sha256-8JX4cgRJZDCBlu5iVL7t5nZSZn8XTk3DU3rasViQgtg=";
   };
 
   dontUnpack = true;
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libnotify
+          libGL
         ]
       }"
   '';
@@ -57,7 +59,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Decentalized and secure messnger";
+    description = "Decentralized and secure messenger";
     mainProgram = "briar-desktop";
     homepage = "https://code.briarproject.org/briar/briar-desktop";
     license = licenses.gpl3;
