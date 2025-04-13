From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-bg: substitute default background path
Date: Sun, 13 Apr 2025 09:26:41 +0000
Message-ID: <398312.patch.1e688997ce4f@nixpkgs.nixlore.dev>
In-Reply-To: <398312@nixpkgs.nixlore.dev>
References: <398312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398312/commits/1e688997ce4fea6d3e62260ec9d415592146aed3
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory `/usr/share/backgrounds/cosmic/` is not accessible on
NixOS because the directory `/usr` does not exist on NixOS. But the
wallpaper image that upstream uses as the default wallpapers is packaged
in the `cosmic-wallpapers` package. So substitute the FHS path with the
path of the wallpaper image from the Nix store, making this work on
NixOS _and_ non-NixOS operating systems.
---
 pkgs/by-name/co/cosmic-bg/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index f81daf1fc9fb..962dd5d91f1b 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  cosmic-wallpapers,
   libcosmicAppHook,
   just,
   nasm,
@@ -21,6 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-4b4laUXTnAbdngLVh8/dD144m9QrGReSEjRZoNR6Iks=";
   };
 
+  postPatch = ''
+    substituteInPlace config/src/lib.rs data/v1/all \
+      --replace-fail '/usr/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg' \
+      "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"
+  '';
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-GLXooTjcGq4MsBNnlpHBBUJGNs5UjKMQJGJuj9UO2wk=";
 
