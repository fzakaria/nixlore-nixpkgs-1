From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] any-nix-shell: add runtime dependencies
Date: Wed, 17 Jul 2024 09:08:06 +0000
Message-ID: <327866.patch.119f78fd477a@nixpkgs.nixlore.dev>
In-Reply-To: <327866@nixpkgs.nixlore.dev>
References: <327866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327866/commits/119f78fd477a2b33f9ea84e3d3d3135227d26169
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any-nix-shell/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/any-nix-shell/package.nix b/pkgs/by-name/an/any-nix-shell/package.nix
index ce1b825d9eca..51891b952875 100644
--- a/pkgs/by-name/an/any-nix-shell/package.nix
+++ b/pkgs/by-name/an/any-nix-shell/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   makeWrapper,
   bash,
+  gnused,
+  which,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +25,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
     cp -r bin $out
-    wrapProgram $out/bin/any-nix-shell --prefix PATH ":" $out/bin
+    wrapProgram $out/bin/any-nix-shell --prefix PATH ":" ${
+      lib.makeBinPath [
+        (placeholder "out")
+        gnused
+        which
+      ]
+    }
   '';
 
   meta = with lib; {
