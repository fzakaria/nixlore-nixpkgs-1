From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] botan: enable building statically
Date: Tue, 03 Sep 2024 10:25:44 +0000
Message-ID: <339226.patch.561eb736d06a@nixpkgs.nixlore.dev>
In-Reply-To: <339226@nixpkgs.nixlore.dev>
References: <339226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339226/commits/561eb736d06a38aae04a884c354bf272873bbc44
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index 5b3b4f04b0f3..82082878df63 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -9,6 +9,7 @@
 , knownVulnerabilities ? [ ]
 , CoreServices ? null
 , Security ? null
+, static ? stdenv.hostPlatform.isStatic # generates static libraries *only*
 , ...
 }:
 
@@ -43,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--cc=clang"
   ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "--cpu=aarch64"
+  ] ++ lib.optionals static [
+    "--enable-static-library"
+    "--disable-shared-library"
   ];
 
   configurePhase = ''
