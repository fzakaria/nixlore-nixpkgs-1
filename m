From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] triforce-lv2: rewrite installPhase
Date: Wed, 25 Jun 2025 16:42:10 +0000
Message-ID: <419960.patch.649940aec1a9@nixpkgs.nixlore.dev>
In-Reply-To: <419960@nixpkgs.nixlore.dev>
References: <419960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419960/commits/649940aec1a9eff8238c2160b365cfd8ac4c9eac
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triforce-lv2/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index 657233da0b8d..c8f175cd5722 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -18,13 +18,19 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-2FC6wlFJkQryA/bcjF0GjrMQVb8hlUY+muFqPqShWss=";
 
-  installPhase = ''
-    export LIBDIR=$out/lib
-    mkdir -p $LIBDIR
+  installPhase =
+    let
+      target = rustPlatform.cargoInstallHook.targetSubdirectory;
+    in
+    ''
+      runHook preInstall
 
-    make
-    make install
-  '';
+      installPath=$out/lib/lv2/triforce.lv2
+      install -Dm0755 target/${target}/release/libtriforce.so $installPath/triforce.so
+      install -Dm0644 {triforce,manifest}.ttl $installPath
+
+      runHook postInstall
+    '';
 
   meta = with lib; {
     homepage = "https://github.com/chadmed/triforce";
