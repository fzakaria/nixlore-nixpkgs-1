From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soupault: remove references to ocaml
Date: Thu, 30 Jan 2025 10:16:02 +0000
Message-ID: <377940.patch.90523ddf6092@nixpkgs.nixlore.dev>
In-Reply-To: <377940@nixpkgs.nixlore.dev>
References: <377940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377940/commits/90523ddf609269d37546439519cef577acbfc77e
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soupault/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soupault/package.nix b/pkgs/by-name/so/soupault/package.nix
index 74a42cc54af4..583ced6bbe5d 100644
--- a/pkgs/by-name/so/soupault/package.nix
+++ b/pkgs/by-name/so/soupault/package.nix
@@ -3,6 +3,8 @@
   darwin,
   fetchzip,
   ocamlPackages,
+  ocaml,
+  removeReferencesTo,
   soupault,
   stdenv,
   testers,
@@ -22,9 +24,11 @@ ocamlPackages.buildDunePackage rec {
     hash = "sha256-UABbrNNcNaN9NgtAjCs4HUoNXMaK4QvCuWERuEnMG6I=";
   };
 
-  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    darwin.sigtool
-  ];
+  nativeBuildInputs =
+    [ removeReferencesTo ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      darwin.sigtool
+    ];
 
   buildInputs = with ocamlPackages; [
     base64
@@ -48,6 +52,10 @@ ocamlPackages.buildDunePackage rec {
     yaml
   ];
 
+  postFixup = ''
+    find "$out" -type f -exec remove-references-to -t ${ocaml} '{}' +
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = soupault;
     command = "soupault --version-number";
