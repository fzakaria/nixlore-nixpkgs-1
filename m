From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] antsimulator: cleanup, use sfml_2
Date: Fri, 07 Mar 2025 00:25:08 +0000
Message-ID: <387764.patch.81fd93bffea3@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/81fd93bffea328651c11bf38cfbd426756932611
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antsimulator/package.nix | 28 ++++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/an/antsimulator/package.nix b/pkgs/by-name/an/antsimulator/package.nix
index 70015266a18b..70cff6f016ec 100644
--- a/pkgs/by-name/an/antsimulator/package.nix
+++ b/pkgs/by-name/an/antsimulator/package.nix
@@ -3,45 +3,49 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  sfml,
+  sfml_2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "antsimulator";
   version = "3.1";
 
   src = fetchFromGitHub {
     owner = "johnBuffer";
     repo = "AntSimulator";
-    rev = "v${version}";
-    sha256 = "sha256-1KWoGbdjF8VI4th/ZjAzASgsLEuS3xiwObulzxQAppA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1KWoGbdjF8VI4th/ZjAzASgsLEuS3xiwObulzxQAppA=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ sfml ];
+  buildInputs = [ sfml_2 ];
 
   postPatch = ''
     substituteInPlace src/main.cpp \
-      --replace "res/" "$out/opt/antsimulator/"
+      --replace-fail "res/" "$out/opt/antsimulator/"
 
     substituteInPlace include/simulation/config.hpp \
-      --replace "res/" "$out/opt/antsimulator/"
+      --replace-fail "res/" "$out/opt/antsimulator/"
 
     substituteInPlace include/render/colony_renderer.hpp \
-      --replace "res/" "$out/opt/antsimulator/"
+      --replace-fail "res/" "$out/opt/antsimulator/"
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm644 -t $out/opt/antsimulator res/*
     install -Dm755 ./AntSimulator $out/bin/antsimulator
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/johnBuffer/AntSimulator";
     description = "Simple Ants simulator";
     mainProgram = "antsimulator";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
