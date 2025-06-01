From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] catppuccin-sddm: remove unneeded qtsvg propagatedBuildInput
Date: Sun, 01 Jun 2025 10:45:31 +0000
Message-ID: <412905.patch.55511e5a5a8b@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/55511e5a5a8b69d4cb55add1fca41277378c854f
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
index 3afb73c99358..798eba7457b8 100644
--- a/pkgs/by-name/ca/catppuccin-sddm/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -5,7 +5,6 @@
   bash,
   just,
   catppuccin-whiskers,
-  kdePackages,
   flavor ? "mocha",
   accent ? "mauve",
   font ? "Noto Sans",
@@ -34,11 +33,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     catppuccin-whiskers
   ];
 
-  propagatedBuildInputs = [
-    # avoid .dev outputs propagation
-    kdePackages.qtsvg.out
-  ];
-
   postPatch = ''
     substituteInPlace justfile \
       --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
