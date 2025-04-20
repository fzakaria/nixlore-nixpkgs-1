From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cro-mag-rally: 3.0.0 -> 3.0.1
Date: Sun, 20 Apr 2025 14:47:15 +0000
Message-ID: <400344.patch.7ded7b5bf051@nixpkgs.nixlore.dev>
In-Reply-To: <400344@nixpkgs.nixlore.dev>
References: <400344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400344/commits/7ded7b5bf05137091906b5677457ae3a2e009749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jorio/CroMagRally/compare/refs/tags/3.0.0...refs/tags/3.0.1

Changelog: https://github.com/jorio/CroMagRally/releases
---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 37 ++++++++++++-----------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index bce0efdf5515..15096c8bd0e9 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -5,25 +5,26 @@
   SDL2,
   libGL,
   cmake,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "CroMagRally";
-  version = "3.0.0-unstable-2023-05-21";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "CroMagRally";
-    rev = "5983de40c180b50bbbec8b04f5f5f1ceccd1901b";
-    hash = "sha256-QbUkrNY7DZQts8xaimE83yXpCweKvnn0uDb1CawLfEE=";
+    tag = finalAttrs.version;
+    hash = "sha256-6KmvILl5tZYxbDYg58LVstmtqoCogc6TV11oagKvqcg=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
-    makeWrapper
+    makeBinaryWrapper
   ];
+
   buildInputs = [
     SDL2
     libGL
@@ -31,22 +32,24 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p "$out/share/CroMagRally"
-    mv Data ReadMe.txt "$out/share/CroMagRally/"
-    install -Dm755 {.,$out/bin}/CroMagRally
-    wrapProgram $out/bin/CroMagRally --chdir "$out/share/CroMagRally"
-    install -Dm644 $src/packaging/cromagrally.desktop $out/share/applications/cromagrally.desktop
-    install -Dm644 $src/packaging/cromagrally-desktopicon.png $out/share/pixmaps/cromagrally-desktopicon.png
+
+    mkdir -p $out/share/CroMagRally
+    mv Data ReadMe.txt $out/share/CroMagRally/
+    install -Dm755 CroMagRally $out/bin/CroMagRally
+    wrapProgram $out/bin/CroMagRally --chdir $out/share/CroMagRally
+    install -Dm644 ${finalAttrs.src}/packaging/io.jor.cromagrally.desktop $out/share/applications/cromagrally.desktop
+    install -Dm644 ${finalAttrs.src}/packaging/io.jor.cromagrally.png $out/share/pixmaps/io.jor.cromagrally.png
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Port of Cro-Mag Rally, a 2000 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/CroMagRally";
     changelog = "https://github.com/jorio/CroMagRally/releases";
-    license = licenses.cc-by-sa-40;
-    maintainers = with maintainers; [ lux ];
-    platforms = platforms.linux;
+    license = lib.licenses.cc-by-sa-40;
+    maintainers = with lib.maintainers; [ lux ];
+    platforms = lib.platforms.linux;
     mainProgram = "CroMagRally";
   };
-}
+})
