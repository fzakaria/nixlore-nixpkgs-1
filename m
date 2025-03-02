From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassette: 0.2.0 -> 0.2.1
Date: Sun, 02 Mar 2025 11:57:49 +0000
Message-ID: <386362.patch.715bf565956d@nixpkgs.nixlore.dev>
In-Reply-To: <386362@nixpkgs.nixlore.dev>
References: <386362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386362/commits/715bf565956d41d566b92f4a1f30ad3b7ea7cc99
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cassette/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
index 9056830b1046..7dfe2e770e06 100644
--- a/pkgs/by-name/ca/cassette/package.nix
+++ b/pkgs/by-name/ca/cassette/package.nix
@@ -19,17 +19,18 @@
   libxml2,
   sqlite,
   webkitgtk_6_0,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "cassette";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "Rirusha";
     repo = "Cassette";
-    rev = "ver-${version}";
-    hash = "sha256-x9BRoLXrCO/7pI392MbO6m39rmpiOdCcp+pOLG6+k/s=";
+    rev = "v${version}";
+    hash = "sha256-DXCOrCntOgUPYMVRqC4jDNTFgUjShCBoYQgLtSnuz6U=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,8 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GTK4/Adwaita application that allows you to use Yandex Music service on Linux operating systems";
     homepage = "https://github.com/Rirusha/Cassette";
