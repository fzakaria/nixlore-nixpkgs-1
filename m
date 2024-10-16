From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-comp: install default config files
Date: Wed, 16 Oct 2024 17:04:57 +0000
Message-ID: <349091.patch.45c0b3e9e546@nixpkgs.nixlore.dev>
In-Reply-To: <349091@nixpkgs.nixlore.dev>
References: <349091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349091/commits/45c0b3e9e546f068d64895094b6b879fcc27b6e5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a Makefile that installs the Rust binary and some default
config files.
---
 pkgs/by-name/co/cosmic-comp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 544c214894a3..c54b4829cd70 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -77,6 +77,14 @@ rustPlatform.buildRustPackage rec {
     "-Wl,--pop-state"
   ];
 
+  makeFlags = [
+    "prefix=$(out)"
+    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  # Use default stdenv installPhase, not the buildRustPackage one.
+  installPhase = "installPhase";
+
   # These libraries are only used by the X11 backend, which will not
   # be the common case, so just make them available, don't link them.
   postInstall = ''
