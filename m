From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] barebox: introduce strictDeps, __structuredAttrs
Date: Sun, 15 Jun 2025 15:20:40 +0000
Message-ID: <416994.patch.85f445b51b4b@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/85f445b51b4b20876b0be6d9e895094597e0241b
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce strictDeps and fix the nativeBuildInputs/buildInputs confusion
that existed beforehand.
---
 pkgs/misc/barebox/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index 2f9174937c70..7e7dc5f43112 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -31,6 +31,7 @@ let
     }@args:
     stdenv.mkDerivation (finalAttrs: {
       pname = "barebox-${defconfig}";
+      strictDeps = true;
 
       version = if version == null then defaultVersion else version;
       src = if src == null then defaultSrc else src;
@@ -43,11 +44,17 @@ let
         bison
         dtc
         flex
+        lzop
         openssl
+        pkg-config
+      ];
+
+      buildInputs = [
         libusb1
         lzop
-        pkg-config
+        openssl
       ];
+
       depsBuildBuild = [ buildPackages.stdenv.cc ];
 
       hardeningDisable = [ "all" ];
@@ -76,6 +83,8 @@ let
 
       enableParallelBuilding = true;
 
+      __structuredAttrs = true;
+
       dontStrip = true;
 
       meta =
