From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] uni2ascii: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:34 +0000
Message-ID: <601308.patch.78f4d8651101@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/78f4d8651101fc6e99673af8f0b44add035dce2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni2ascii/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/un/uni2ascii/package.nix b/pkgs/by-name/un/uni2ascii/package.nix
index e1e251b8200d..227f19228357 100644
--- a/pkgs/by-name/un/uni2ascii/package.nix
+++ b/pkgs/by-name/un/uni2ascii/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7tjYOpwdLb0NfKTFJRmYg9cxfWiLQhtXjQmKJ7b/cFY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/u2a
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     (fetchurl {
       url = "https://github.com/Homebrew/formula-patches/raw/bb92449ad6b3878b4d6f472237152df28080df86/uni2ascii/uni2ascii-4.20.patch";
