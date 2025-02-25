From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ddnet: fix licenses
Date: Tue, 25 Feb 2025 14:13:35 +0000
Message-ID: <385026.patch.8a031ae182bd@nixpkgs.nixlore.dev>
In-Reply-To: <385026@nixpkgs.nixlore.dev>
References: <385026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385026/commits/8a031ae182bd3a8b321140e5e5252769fd85b8ef
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/ddnet/ddnet/blob/33ae91335044b95bf28d9b753e6c8a20baa04eeb/license.txt

Upstream code is licensed under zlib, some assets are CC-BY-SA-3.0 and
fonts are OFL-1.1

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/dd/ddnet/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index d4db65ba9c74..4753f06e7894 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
     install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/DDNet"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Teeworlds modification with a unique cooperative gameplay";
     longDescription = ''
       DDraceNetwork (DDNet) is an actively maintained version of DDRace,
@@ -126,8 +126,12 @@ stdenv.mkDerivation rec {
       design your own maps, or run your own server.
     '';
     homepage = "https://ddnet.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = with lib.licenses; [
+      zlib
+      ofl
+      cc-by-sa-30
+    ];
+    maintainers = with lib.maintainers; [
       lom
       ncfavier
       Scrumplex
