From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] pop-launcher: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:50 +0000
Message-ID: <599787.patch.7a3062c69482@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/7a3062c69482eb32776656e4b0b392671dc25992
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112050.BeJgyGPCCAO9Vt2RiIYJb2PA_O9rW4PAnUsubQYbfdE@z>

Diff: https://github.com/pop-os/launcher/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 1c8bb0df3f58c9c89d0d2f31a97b700ba771ae0d)
---
 pkgs/by-name/po/pop-launcher/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
index e3e82e895538..9430e81a716f 100644
--- a/pkgs/by-name/po/pop-launcher/package.nix
+++ b/pkgs/by-name/po/pop-launcher/package.nix
@@ -6,6 +6,7 @@
   just,
   pkg-config,
   fd,
+  aws-lc,
   libqalculate,
   libxkbcommon,
   nixosTests,
@@ -14,13 +15,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pop-launcher";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "launcher";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-K2g/aPkC3EK+ew33oqFdJm/pK7Wzzljrz78c5UC6+Qk=";
+    hash = "sha256-x1QhMVlVvGA+S4LVlk0rPYSUcXV5w3DHGu3nzFaFnfA=";
   };
 
   __structuredAttrs = true;
@@ -29,16 +30,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just
     pkg-config
   ];
+
   buildInputs = [
+    aws-lc
     libxkbcommon
   ];
 
-  cargoHash = "sha256-k57ondlF1xu5/GU9QzKkT5F2caFNNPC6/Bj2HWwzzGI=";
+  cargoHash = "sha256-hNDmj31bjdz1UgUiyEzyg1yr8zVwTqtJKDEzh30I3zw=";
 
   cargoBuildFlags = [
     "--package"
     "pop-launcher-bin"
   ];
+
   cargoTestFlags = [
     "--package"
     "pop-launcher-bin"
