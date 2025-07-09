From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] feat: Use finalAttrs idiom instead of rec
Date: Wed, 09 Jul 2025 06:42:56 +0000
Message-ID: <423710.patch.3d1348838096@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/3d1348838096326aba506a768c94e7474f188c1d
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 788b911a452b..a6df210fc667 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -22,14 +22,14 @@ let
   nodejs = nodejs_22;
 in
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "theia";
   version = "1.63.2";
 
   src = fetchFromGitHub {
     owner = "eclipse-theia";
     repo = "theia";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XMI+QsxXdrNSU+zJe+lOfYGkTimYiUJszYVE/sKfVHk=";
   };
 
@@ -72,7 +72,7 @@ buildNpmPackage rec {
       EclipseSource, TypeFox and Red Hat.
     '';
     homepage = "https://github.com/eclipse-theia/theia";
-    changelog = "https://github.com/eclipse-theia/theia/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/eclipse-theia/theia/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
       gpl2Only
@@ -88,4 +88,4 @@ buildNpmPackage rec {
     mainProgram = "theia";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
