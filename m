From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: fix build with GCC 14
Date: Wed, 18 Dec 2024 08:45:17 +0000
Message-ID: <366100.patch.5dac4a4a3eab@nixpkgs.nixlore.dev>
In-Reply-To: <366100@nixpkgs.nixlore.dev>
References: <366100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366100/commits/5dac4a4a3eab5b86d3a336e2795528fcff5be8bc
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 20526efebc91..240649377a43 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -2,6 +2,7 @@
   cmake,
   copyPkgconfigItems,
   fetchFromGitHub,
+  fetchpatch,
   fmt,
   git,
   gitUpdater,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Nf0YntB1A3AH0MTXlfUHhxYbzZqeB0EH9Fe9Xrqdsts=";
   };
 
+  patches = [
+    # fix for build with GCC 14
+    (fetchpatch {
+      url = "https://github.com/v-novaltd/LCEVCdec/commit/43ef5a17ec1ced77f834136945b3cbfe2e46b9b4.patch";
+      hash = "sha256-8OgPh6v+nmRIUB6flR93qOjvaL8fUJdqIe48ZA+8Pr0=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace cmake/tools/version_files.py \
       --replace-fail "args.git_version" '"${finalAttrs.version}"' \
