From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taskwarrior3: 3.2.0-unstable-2024-12-1{7-8}
Date: Wed, 18 Dec 2024 00:24:47 +0000
Message-ID: <366026.patch.a8d76db13501@nixpkgs.nixlore.dev>
In-Reply-To: <366026@nixpkgs.nixlore.dev>
References: <366026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366026/commits/a8d76db13501f031c9df1efbb1789cfe7528ea33
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior3/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 659ba0c98060..be73d71ba212 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -22,18 +22,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taskwarrior";
-  version = "3.2.0-unstable-2024-12-17";
+  version = "3.2.0-unstable-2024-12-18";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
-    rev = "cc505e488184e958bcaedad6fed86f91d128e6bd";
-    hash = "sha256-M9pRoilxTHppX/efvppBI+QiPYXBEkvWxiEnodjqryk=";
+    rev = "dcbe916286792e6f5d2d3af3baab79918ebc5f71";
+    hash = "sha256-jma1BYZugMH+JiX5Xu6VI8ZFn4FBr1NxbNrOHX0bFk0=";
     fetchSubmodules = true;
   };
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "${finalAttrs.pname}-${finalAttrs.version}-cargo-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-QPnW+FWbsjvjQr5CRuOGLIaUWSGItlFDwLEtZfRbihA="; # For fetchCargoTarball with name arguments
+    hash = "sha256-yaIjtwZuYqyiXHxq4NDuZC9aE+mYpovXygxWENf6v1o=";
   };
 
   postPatch = ''
@@ -58,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Contains Bash and Python scripts used while testing.
   preConfigure =
     ''
-      # https://github.com/GothenburgBitFactory/taskwarrior/pull/3728
-      chmod -R +x test/test_hooks
       patchShebangs test
     ''
     + lib.optionalString (builtins.length finalAttrs.failingTests > 0) ''
