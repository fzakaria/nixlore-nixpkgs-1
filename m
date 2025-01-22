From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] roogle: 0.1.4 -> 1.0.2
Date: Wed, 22 Jan 2025 21:28:38 +0000
Message-ID: <375938.patch.26e8a16e89c5@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/26e8a16e89c5c7995c9b33e90bf74a95b8361204
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untested but the old tag no longer exists.  Based on the changes to
the README, I /think/ it's no longer necessary to manually install the
assets.
---
 pkgs/by-name/ro/roogle/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/roogle/package.nix b/pkgs/by-name/ro/roogle/package.nix
index 26cb21501157..bc3f2b12b1c5 100644
--- a/pkgs/by-name/ro/roogle/package.nix
+++ b/pkgs/by-name/ro/roogle/package.nix
@@ -6,21 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "roogle";
-  version = "0.1.4";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "hkmatsumoto";
     repo = pname;
     rev = version;
-    sha256 = "1h0agialbvhhiijkdnr47y7babq432limdl6ag2rmjfs7yishn4r";
+    sha256 = "sha256-oeQwRcDn4X/CL+O4APmGv9T19c9oD5tCBRz4K41K1Zg=";
   };
 
-  cargoHash = "sha256-CzFfFKTmBUAafk8PkkWmUkRIyO+yEhmCfN1zsLRq4Iw=";
-
-  postInstall = ''
-    mkdir -p $out/share/roogle
-    cp -r assets $out/share/roogle
-  '';
+  cargoHash = "sha256-x5OHZEr4TI7PXvRKQVWxwsrgbIvUjo7fq8zj1DL9slc=";
 
   meta = with lib; {
     description = "Rust API search engine which allows you to search functions by names and type signatures";
