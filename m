From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] surfraw: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:38 +0000
Message-ID: <601313.patch.405b5fa0f394@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/405b5fa0f394904620db09cd7cfd40eef05cc2c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfraw/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/su/surfraw/package.nix b/pkgs/by-name/su/surfraw/package.nix
index c9848c157ba6..f4d2e65bab03 100644
--- a/pkgs/by-name/su/surfraw/package.nix
+++ b/pkgs/by-name/su/surfraw/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   perl,
 }:
 
@@ -18,8 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-opensearch"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ perl ];
 
+  # Shebangs of surfraw and the elvi
+  buildInputs = [ bashNonInteractive ];
+
   meta = {
     description = "Provides a fast unix command line interface to a variety of popular WWW search engines and other artifacts of power";
     homepage = "https://gitlab.com/surfraw/Surfraw";
