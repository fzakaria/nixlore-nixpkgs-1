From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/77] echidna: fix build on aarch64-darwin
Date: Sun, 14 Jul 2024 22:52:39 +0000
Message-ID: <327219.patch.cb10e910778f@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219/commits/cb10e910778f8509236cb11603542cda425e27e1
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/echidna/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
index d7e51f7866f6..9f9a0c009fbb 100644
--- a/pkgs/tools/security/echidna/default.nix
+++ b/pkgs/tools/security/echidna/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   fetchpatch,
   mkDerivation,
@@ -7,7 +8,7 @@
   slither-analyzer,
 }:
 
-mkDerivation rec {
+mkDerivation (rec {
   pname = "echidna";
   version = "2.2.3";
 
@@ -106,4 +107,12 @@ mkDerivation rec {
   ];
   platforms = lib.platforms.unix;
   mainProgram = "echidna-test";
-}
+
+} // lib.optionalAttrs (stdenv.isDarwin && stdenv.isAarch64) {
+
+  # https://github.com/NixOS/nixpkgs/pull/304352
+  postInstall = with haskellPackages; ''
+    remove-references-to -t ${warp.out} "$out/bin/echidna"
+    remove-references-to -t ${wreq.out} "$out/bin/echidna"
+  '';
+})
