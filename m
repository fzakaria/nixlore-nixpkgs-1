From: "Aos Dabbagh" <25783780+aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypridle: 0.1.5 -> 0.1.6
Date: Sun, 30 Mar 2025 04:34:36 +0000
Message-ID: <394520.patch.4e2dc2f55d26@nixpkgs.nixlore.dev>
In-Reply-To: <394520@nixpkgs.nixlore.dev>
References: <394520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394520/commits/4e2dc2f55d26f2fae7fa494e49737822a27d5595
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypridle/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 19697748d968..81c90c35b0c3 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
-  hyprutils,
   wayland,
   wayland-protocols,
   wayland-scanner,
   hyprlang,
+  hyprutils,
+  hyprland-protocols,
+  hyprwayland-scanner,
   sdbus-cpp_2,
   systemdLibs,
   nix-update-script,
@@ -16,19 +18,22 @@
 
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "hypridle";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hypridle";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-esE2L7+9CsmlSjTIHwU9VAhzvsFSMC3kO7EiutCPQpg=";
+    hash = "sha256-uChAGmceKS9F9jqs1xb58BLTVZLF+sFU00MWDEVfYLg=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    hyprwayland-scanner
     wayland-scanner
+    hyprland-protocols
+    wayland-protocols
   ];
 
   buildInputs = [
