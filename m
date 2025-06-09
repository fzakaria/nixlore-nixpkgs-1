From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacebar: refactor package definitions
Date: Mon, 09 Jun 2025 16:31:38 +0000
Message-ID: <415363.patch.f9367aa88d89@nixpkgs.nixlore.dev>
In-Reply-To: <415363@nixpkgs.nixlore.dev>
References: <415363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415363/commits/f9367aa88d89dd7f10e59a1480acd5a78c04b89b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacebar/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
index a75a090546fb..b4f94ebff95c 100644
--- a/pkgs/by-name/sp/spacebar/package.nix
+++ b/pkgs/by-name/sp/spacebar/package.nix
@@ -2,24 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "spacebar";
   version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "cmacrae";
     repo = "spacebar";
-    rev = "v${version}";
-    sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1/
-    cp ./bin/spacebar $out/bin/spacebar
-    cp ./doc/spacebar.1 $out/share/man/man1/spacebar.1
+    runHook preInstall
+    install -Dm555 ./bin/spacebar $out/bin/spacebar
+    installManPage ./doc/spacebar.1
+    runHook postInstall
   '';
 
   meta = {
@@ -29,4 +34,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.cmacrae ];
     license = lib.licenses.mit;
   };
-}
+})
