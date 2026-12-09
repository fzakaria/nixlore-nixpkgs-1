From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] cosmic-files: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:27 +0000
Message-ID: <599787.patch.b91c508f3b6e@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/b91c508f3b6ee1b5963505be462b77f89a8a0486
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112027.qMx8yRK0dEInZwKZutZo5PRjSTFgR4peJ19f0er2Zi8@z>

Diff: https://github.com/pop-os/cosmic-files/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 529825974a8acea81936e566f4ff2cdaa4e5633d)
---
 pkgs/by-name/co/cosmic-files/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index 9e656e93dd03..bb60b8319816 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -7,23 +7,24 @@
   libcosmicAppHook,
   glib,
   zstd,
+  shared-mime-info,
   nix-update-script,
   nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-files";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-files";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-kPiOaFkOqZxy2De3ln3T/chtKLQWkT4469flb62AOoE=";
+    hash = "sha256-9xl49ICrC+tDcNvvJa4YZxF120Iq0KT2HGBz/qOzHY0=";
   };
 
-  cargoHash = "sha256-W9J736EyQ5o8WlQDYwmE1B4uD0/TgnF+OL5M/oidbnE=";
+  cargoHash = "sha256-V+bbFnOkaxviQNwMKLpF8taZWjDc9NYfqSyAKdDVYO0=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -41,6 +42,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  nativeCheckInputs = [ shared-mime-info ];
+
+  preCheck = ''
+    addToSearchPath "XDG_DATA_DIRS" "${shared-mime-info}/share"
+  '';
+
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
