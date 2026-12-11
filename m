From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] rrootage: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:38 +0000
Message-ID: <600691.patch.8aa71eae98d5@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/8aa71eae98d58a7b213fc9fc4a6fcf4f2fbb3783
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rr/rrootage/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rr/rrootage/package.nix b/pkgs/by-name/rr/rrootage/package.nix
index 5adfb52ebd76..8ccc449340de 100644
--- a/pkgs/by-name/rr/rrootage/package.nix
+++ b/pkgs/by-name/rr/rrootage/package.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation {
     substituteInPlace "src/barragemanager.cc" --replace "/usr/share/games/rrootage" "$out/share/games/rrootage"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ SDL ];
+
   buildInputs = [
     libGL
     libGLU
@@ -59,8 +64,8 @@ stdenv.mkDerivation {
   ];
 
   makeFlags = [
-    "-C src"
-    "-f makefile.lin"
+    "--directory=src"
+    "--file=makefile.lin"
   ];
 
   hardeningDisable = [
