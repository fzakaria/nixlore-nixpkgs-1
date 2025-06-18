From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: explicitly set commit hash to "Nixpkgs"
Date: Wed, 18 Jun 2025 12:52:57 +0000
Message-ID: <417830.patch.f2352c2c8ba7@nixpkgs.nixlore.dev>
In-Reply-To: <417830@nixpkgs.nixlore.dev>
References: <417830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417830/commits/f2352c2c8ba730084405bd714f1a6eb0792e5dec
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends[^1] that in build environments where the Git history
is not available, packagers should manually set the commit hash. Given
that currently in Nixpkgs we don't have a great way of obtaining the hash
through the usual fetchers and update scripts, we could just set it to
"Nixpkgs" for now, to indicate to the user that their Niri binary is
built from Nixpkgs and not from source, for example.

[^1]: https://github.com/YaLTeR/niri/wiki/Packaging-niri#version-string
---
 pkgs/by-name/ni/niri/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 3c473ac59cd2..6fd08908d0d7 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -110,6 +110,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "-Wl,--pop-state"
       ]
     );
+
+    # Upstream recommends setting the commit hash manually when in a
+    # build environment where the Git repository is unavailable.
+    # See https://github.com/YaLTeR/niri/wiki/Packaging-niri#version-string
+    NIRI_BUILD_COMMIT = "Nixpkgs";
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
