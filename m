From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] dd_rescue: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:38 +0000
Message-ID: <600993.patch.d5e0770620fa@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/d5e0770620fa07b3c644dc247c0fba37dbea7e71
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/dd_rescue/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/dd_rescue/package.nix b/pkgs/by-name/dd/dd_rescue/package.nix
index 2216bc06b1e6..c5a6ff31939d 100644
--- a/pkgs/by-name/dd/dd_rescue/package.nix
+++ b/pkgs/by-name/dd/dd_rescue/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoconf,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +20,14 @@ stdenv.mkDerivation rec {
     sha256 = "0br6fs23ybmic3i5s1w4k4l8c2ph85ax94gfp2lzjpxbvl73cz1g";
   };
 
-  buildInputs = [ autoconf ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ autoconf ];
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of dd_rhelp and its test scripts
+  ];
 
   preBuild = ''
     substituteInPlace Makefile \
