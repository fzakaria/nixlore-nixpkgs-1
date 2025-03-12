From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 11:13:57 +0000
Message-ID: <389190.patch.9b28516ec8d4@nixpkgs.nixlore.dev>
In-Reply-To: <389190@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190/commits/9b28516ec8d4551d62a31457e4a4f8a67d181f1d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 457f6985a7e0..a0f31d08ca54 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   fetchpatch2,
+  fetchurl,
   cmake,
   ninja,
   ffmpeg-headless,
@@ -76,8 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  doCheck = true;
+  checkPhase =
+    let
+      exampleAudio = fetchurl {
+        # Sourced from https://archive.org/details/Dvorak_Symphony_9/01.Adagio-Allegro_Molto.mp3
+        name = "Dvorak_Symphony_9_1.mp3";
+        url = "https://archive.org/download/Dvorak_Symphony_9/01.Adagio-Allegro_Molto.mp3";
+        hash = "sha256-I+Ve3/OpL+3Joc928F8M21LhCH2eQfRtaJVx9mNOLW0=";
+        meta.license = lib.licenses.publicDomain;
+      };
+
+      # sha256 because actual output of fpcalc is quite long
+      expectedHash = "c47ae40e02caf798ff5ab4d91ff00cfdca8f6786c581662436941d3e000c9aac";
+    in
+    ''
+      runHook preCheck
+      tests/all_tests
+      ${lib.optionalString withTools "diff -u <(src/cmd/fpcalc ${exampleAudio} | sha256sum | cut -c-64) <(echo '${expectedHash}')"}
+      runHook postCheck
+    '';
+
   meta =
     {
+      changelog = "https://github.com/acoustid/chromaprint/releases/tag/v${finalAttrs.version}";
       homepage = "https://acoustid.org/chromaprint";
       description = "AcoustID audio fingerprinting library";
       license = lib.licenses.lgpl21Plus;
