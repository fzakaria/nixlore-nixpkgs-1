From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkKdeDerivation: provide proper stdenv when asked for
Date: Mon, 06 Jan 2025 13:36:27 +0000
Message-ID: <371444.patch.76872bacbb0a@nixpkgs.nixlore.dev>
In-Reply-To: <371444@nixpkgs.nixlore.dev>
References: <371444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371444/commits/76872bacbb0ae14ea771816ac50cd702f07bc0d8
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 515862d10f92..518efd7c7b64 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -5,6 +5,7 @@
   fetchurl,
   libsForQt5,
   qt6Packages,
+  stdenv,
   cmark,
   gpgme,
   taglib,
@@ -65,6 +66,10 @@ let
         # Alias because it's just data
         plasma-wayland-protocols = libsForQt5.plasma-wayland-protocols;
 
+        # Alias because `self.callPackage` would give deprecated
+        # `qt6Packages.stdenv` when asked for `stdenv`
+        inherit stdenv;
+
         selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
         alpaka = self.callPackage ./misc/alpaka { };
