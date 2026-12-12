From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rosenpass-tools: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 05:58:46 +0000
Message-ID: <601174.patch.972215fc5b75@nixpkgs.nixlore.dev>
In-Reply-To: <601174@nixpkgs.nixlore.dev>
References: <601174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601174/commits/972215fc5b7542a1eda0160eb7597606e725769a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6108ce90c514cf2a89c7811538d644868359e40)
---
 pkgs/by-name/ro/rosenpass-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ro/rosenpass-tools/package.nix b/pkgs/by-name/ro/rosenpass-tools/package.nix
index cd197264491f..21b1f09109be 100644
--- a/pkgs/by-name/ro/rosenpass-tools/package.nix
+++ b/pkgs/by-name/ro/rosenpass-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeWrapper,
   installShellFiles,
+  bashNonInteractive,
   coreutils,
   findutils,
   gawk,
@@ -13,11 +14,17 @@ stdenv.mkDerivation {
   inherit (rosenpass) version src;
   pname = "rosenpass-tools";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebang of the wrapped rp
+  buildInputs = [ bashNonInteractive ];
+
   postInstall = ''
     install -D $src/rp $out/bin/rp
     installManPage $src/doc/rp.1
