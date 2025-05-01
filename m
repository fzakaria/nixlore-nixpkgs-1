From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] csvquote: fix cross patching
Date: Thu, 01 May 2025 00:29:17 +0000
Message-ID: <403184.patch.b02060cf8e01@nixpkgs.nixlore.dev>
In-Reply-To: <403184@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184/commits/b02060cf8e01217d940fa5d52f97e009bccccfc4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvquote/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csvquote/package.nix b/pkgs/by-name/cs/csvquote/package.nix
index 7a3b1c8bab15..0342ee16641c 100644
--- a/pkgs/by-name/cs/csvquote/package.nix
+++ b/pkgs/by-name/cs/csvquote/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  coreutils,
   patsh,
 }:
 
@@ -25,6 +26,9 @@ stdenv.mkDerivation rec {
     patsh
   ];
 
+  # needed for cross
+  buildInputs = [ coreutils ];
+
   makeFlags = [
     "BINDIR=$(out)/bin"
   ];
@@ -35,7 +39,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     substituteAllInPlace $out/bin/csvheader
-    patsh $out/bin/csvheader -fs ${builtins.storeDir}
+    patsh $out/bin/csvheader -fs ${builtins.storeDir} --path "$HOST_PATH"
   '';
 
   meta = with lib; {
