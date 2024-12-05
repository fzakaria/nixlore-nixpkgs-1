From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfst-ospell: 0.5.3 -> 0.5.4
Date: Thu, 05 Dec 2024 06:56:17 +0000
Message-ID: <361979.patch.8f97a00f0871@nixpkgs.nixlore.dev>
In-Reply-To: <361979@nixpkgs.nixlore.dev>
References: <361979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361979/commits/8f97a00f0871839c4902f057095b30043296740e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/hfst/hfst-ospell/compare/v0.5.3...v0.5.4
---
 pkgs/by-name/hf/hfst-ospell/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/hf/hfst-ospell/package.nix b/pkgs/by-name/hf/hfst-ospell/package.nix
index 823bcbbe8c08..eda613aede61 100644
--- a/pkgs/by-name/hf/hfst-ospell/package.nix
+++ b/pkgs/by-name/hf/hfst-ospell/package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , autoreconfHook
 , fetchFromGitHub
-, fetchpatch
 , icu
 , libarchive
 , pkg-config
@@ -10,24 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hfst-ospell";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "hfst";
     repo = "hfst-ospell";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-16H1nbAIe+G71+TnlLG0WnH9LktZwmc0d0O+oYduH1k=";
+    hash = "sha256-BmM0acqPL8qPOJ0KEkcI264xj89v+VaItZ0yS8QLF3o=";
   };
 
-  patches = [
-    # Pull upstream fix for gcc-13
-    (fetchpatch {
-      name = "cstdint.patch";
-      url = "https://github.com/hfst/hfst-ospell/commit/7481bffbf622bc9aee3547183fbe8db9cf8b22ce.patch";
-      hash = "sha256-q/B5mLx8Oc0nIRe3n3gl0OTyjIaEMCBsPc1GvpE226c=";
-    })
-  ];
-
   buildInputs = [
     icu
     libarchive
