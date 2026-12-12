From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kaldi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:47:04 +0000
Message-ID: <601280.patch.7ed0b59db05f@nixpkgs.nixlore.dev>
In-Reply-To: <601280@nixpkgs.nixlore.dev>
References: <601280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601280/commits/7ed0b59db05f3c5a1d32f558fa37ac828c15c2a9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaldi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index ddc848a2b026..8e184128839d 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   openblas,
   blas,
   lapack,
@@ -51,9 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     openblas
     icu
+    bashNonInteractive # Shebangs of the scripts in share/kaldi/egs
   ];
 
   nativeBuildInputs = [
