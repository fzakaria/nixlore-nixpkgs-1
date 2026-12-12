From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] html-xml-utils: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:28 +0000
Message-ID: <601308.patch.9629d702d4b7@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/9629d702d4b7347a39e3a065862e256bd4e308e1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html-xml-utils/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ht/html-xml-utils/package.nix b/pkgs/by-name/ht/html-xml-utils/package.nix
index 182fbc77cda0..f4f6b3c81b1f 100644
--- a/pkgs/by-name/ht/html-xml-utils/package.nix
+++ b/pkgs/by-name/ht/html-xml-utils/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   curl,
   gperf,
   libiconv,
@@ -18,9 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./gcc15.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ gperf ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of hxcite-mkbib
     curl
     libiconv
   ];
