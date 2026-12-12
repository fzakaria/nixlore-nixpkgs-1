From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gnu-cim: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:31:50 +0000
Message-ID: <601267.patch.3e6c16a6fbf1@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267/commits/3e6c16a6fbf133f464c8656009559e2f9f05d20f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-cim/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnu-cim/package.nix b/pkgs/by-name/gn/gnu-cim/package.nix
index e70d907538ed..533997ad361c 100644
--- a/pkgs/by-name/gn/gnu-cim/package.nix
+++ b/pkgs/by-name/gn/gnu-cim/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uQcXtm7EAFA73WnlN+i38+ip0QbDupoIoErlc2mgaak=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/cim2latex, bin/cim2ps and bin/cimindent
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     for fname in lib/{simulation,simset}.c; do
       substituteInPlace "$fname" \
