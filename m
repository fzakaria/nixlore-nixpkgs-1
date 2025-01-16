From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flips: unstable-2023-03-15 -> 189
Date: Thu, 16 Jan 2025 00:34:04 +0000
Message-ID: <374178.patch.7f79e031c087@nixpkgs.nixlore.dev>
In-Reply-To: <374178@nixpkgs.nixlore.dev>
References: <374178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374178/commits/7f79e031c087f21a6ceee5a7d2471652f8a5dd76
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flips/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index d6a7a808243d..de150ebc9f33 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -8,39 +8,37 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "flips";
-  version = "unstable-2023-03-15";
+  version = "189";
 
   src = fetchFromGitHub {
     owner = "Alcaro";
     repo = "Flips";
-    rev = "fdd5c6e34285beef5b9be759c9b91390df486c66";
-    hash = "sha256-uuHgpt7aWqiMTUILm5tAEGGeZrls3g/DdylYQgsfpTw=";
+    tag = "v${version}";
+    hash = "sha256-xTqWjDgdSsOLEd7OfC8s/oG9EbHcxglSj7ebhT31/Vo=";
   };
 
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
   ];
+
   buildInputs = [
     gtk3
     libdivsufsort
   ];
+
   patches = [ ./use-system-libdivsufsort.patch ];
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
-  buildPhase = ''
-    runHook preBuild
-    ./make.sh
-    runHook postBuild
-  '';
 
-  meta = with lib; {
+  meta = {
     description = "Patcher for IPS and BPS files";
     homepage = "https://github.com/Alcaro/Flips";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aleksana ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "flips";
   };
 }
