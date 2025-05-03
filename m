From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flips: Darwin support
Date: Sat, 03 May 2025 07:42:29 +0000
Message-ID: <403838.patch.e99e423033f2@nixpkgs.nixlore.dev>
In-Reply-To: <403838@nixpkgs.nixlore.dev>
References: <403838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403838/commits/e99e423033f269c943ec925560b54379b0d21b82
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flips/package.nix | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index 6ba965db41c2..c7a629ca7a42 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -2,9 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gtk3,
   libdivsufsort,
   pkg-config,
+
+  withGTK3 ? !stdenv.hostPlatform.isDarwin,
+  gtk3,
+  llvmPackages,
   wrapGAppsHook3,
 }:
 
@@ -21,24 +24,34 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook3
-  ];
+  ] ++ lib.optional withGTK3 wrapGAppsHook3;
 
-  buildInputs = [
-    gtk3
-    libdivsufsort
-  ];
+  buildInputs =
+    [
+      libdivsufsort
+    ]
+    ++ lib.optional withGTK3 gtk3
+    ++ lib.optional (withGTK3 && stdenv.hostPlatform.isDarwin) llvmPackages.openmp;
 
   patches = [ ./use-system-libdivsufsort.patch ];
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "TARGET=${if withGTK3 then "gtk" else "cli"}"
+  ];
+
+  installPhase = lib.optionalString (!withGTK3) ''
+    runHook preInstall
+    install -Dm755 flips -t $out/bin
+    runHook postInstall
+  '';
 
   meta = {
     description = "Patcher for IPS and BPS files";
     homepage = "https://github.com/Alcaro/Flips";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "flips";
   };
 }
