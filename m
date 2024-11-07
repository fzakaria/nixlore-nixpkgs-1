From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diebahn: 2.7.0 -> 2.7.1
Date: Thu, 07 Nov 2024 16:47:34 +0000
Message-ID: <354269.patch.af0f979e328d@nixpkgs.nixlore.dev>
In-Reply-To: <354269@nixpkgs.nixlore.dev>
References: <354269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354269/commits/af0f979e328ddb2b18dd8dfd26afcf62c83d9937
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/railway/-/compare/2.7.0...2.7.1

Changelog: https://gitlab.com/schmiddi-on-mobile/railway/-/blob/2.7.1/CHANGELOG.md
---
 pkgs/applications/misc/diebahn/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/diebahn/default.nix b/pkgs/applications/misc/diebahn/default.nix
index 0212547a75a6..22cc9374df3b 100644
--- a/pkgs/applications/misc/diebahn/default.nix
+++ b/pkgs/applications/misc/diebahn/default.nix
@@ -17,23 +17,24 @@
 , pango
 , gettext
 , darwin
+, blueprint-compiler
 }:
 
 stdenv.mkDerivation rec {
   pname = "diebahn";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "railway";
     rev = version;
-    hash = "sha256-ps55DiAsetmdcItZKcfyYDD0q0w1Tkf/U48UR/zQx1g=";
+    hash = "sha256-SLZJiCkHUS2p7cNk3i3yO2c3tWR4T4ch+zJ1iYEkS6E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "${pname}-${src}";
     inherit src;
-    hash = "sha256-StJxWasUMj9kh9rLs4LFI3XaZ1Z5pvFBjEjtp79WZjg=";
+    hash = "sha256-XYlRm8yqQr9ZNV7jQeuR8kvqFNudUjJlzE6h9X0zq0Y=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustc
     wrapGAppsHook4
+    blueprint-compiler
   ];
 
   buildInputs = [
