From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wofi-emoji: 1.0.0 -> 1.1.0
Date: Wed, 12 Mar 2025 20:55:21 +0000
Message-ID: <389355.patch.b591b9f9b248@nixpkgs.nixlore.dev>
In-Reply-To: <389355@nixpkgs.nixlore.dev>
References: <389355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389355/commits/b591b9f9b248043cc649c7acf9a6f6c141f6142f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wofi-emoji/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wo/wofi-emoji/package.nix b/pkgs/by-name/wo/wofi-emoji/package.nix
index cef2eb0f4780..3ba5e16bab46 100644
--- a/pkgs/by-name/wo/wofi-emoji/package.nix
+++ b/pkgs/by-name/wo/wofi-emoji/package.nix
@@ -11,22 +11,23 @@
 
 let
   emojiJSON = fetchurl {
-    url = "https://raw.githubusercontent.com/muan/emojilib/v3.0.11/dist/emoji-en-US.json";
-    hash = "sha256-WHqCSNgDzc6ZASdVrwPvsU4MtBcYLKDp2D2Hykrq1sI=";
+    url = "https://raw.githubusercontent.com/muan/emojilib/v4.0.0/dist/emoji-en-US.json";
+    hash = "sha256-IoU9ZPCqvSPX4DmfC+r5MiglhFc41XMRrbJRL9ZNrvs=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "wofi-emoji";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Zeioth";
     repo = "wofi-emoji";
-    rev = "v${version}";
-    hash = "sha256-wLZK7RcDxxlYuu27WNj+SoRoBiCqk9whp4Fyg0SOoPA=";
+    tag = "v${version}";
+    hash = "sha256-NHiAAPRbIz0sC5yh9DTDmIU3zDBFIlUsbpW4HAPr5C8=";
   };
 
   nativeBuildInputs = [ jq ];
+
   buildInputs = [
     wofi
     wtype
@@ -35,11 +36,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace build.sh \
-      --replace 'curl ${emojiJSON.url}' 'cat ${emojiJSON}'
+      --replace-fail 'curl ${emojiJSON.url}' 'cat ${emojiJSON}'
     substituteInPlace wofi-emoji \
-      --replace 'wofi' '${wofi}/bin/wofi' \
-      --replace 'wtype' '${wtype}/bin/wtype' \
-      --replace 'wl-copy' '${wl-clipboard}/bin/wl-copy'
+      --replace-fail 'wofi' '${wofi}/bin/wofi' \
+      --replace-fail 'wtype' '${wtype}/bin/wtype' \
+      --replace-fail 'wl-copy' '${wl-clipboard}/bin/wl-copy'
   '';
 
   buildPhase = ''
