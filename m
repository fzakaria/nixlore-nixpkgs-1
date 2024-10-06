From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrq: fix sourceRoot
Date: Sun, 06 Oct 2024 14:28:05 +0000
Message-ID: <346888.patch.cdbeda1d7372@nixpkgs.nixlore.dev>
In-Reply-To: <346888@nixpkgs.nixlore.dev>
References: <346888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346888/commits/cdbeda1d7372efcfe93c6456a18b05beffdb6a80
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrq/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
index 47113716ab8e..751d17b4c483 100644
--- a/pkgs/by-name/qr/qrq/package.nix
+++ b/pkgs/by-name/qr/qrq/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-uuETGbv5qm0Z+45+kK66SBHhQ0Puu6I5z+TWIh3iR2g=";
   };
 
+  sourceRoot = "${src.name}/src";
+
   buildInputs = [
     ncurses
     pulseaudio
@@ -28,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace src/qrq.c \
+    substituteInPlace qrq.c \
       --replace-fail '[80]' '[4000]' \
       --replace-fail '80,' '4000,'
   '';
