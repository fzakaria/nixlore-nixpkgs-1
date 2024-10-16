From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gef: allow changing default gdb binary
Date: Wed, 16 Oct 2024 03:31:52 +0000
Message-ID: <348948.patch.0ee2f49de7b8@nixpkgs.nixlore.dev>
In-Reply-To: <348948@nixpkgs.nixlore.dev>
References: <348948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348948/commits/0ee2f49de7b84f74b8f8b1fa98939e05bc42d62a
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gef/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gef/package.nix b/pkgs/by-name/ge/gef/package.nix
index fd3071a08175..821b8344a240 100644
--- a/pkgs/by-name/ge/gef/package.nix
+++ b/pkgs/by-name/ge/gef/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , makeWrapper
 , gdb
+, gdb-binary ? "${lib.getExe gdb}"
 , python3
 , bintools-unwrapped
 , file
@@ -37,7 +38,7 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/share/gef
     cp gef.py $out/share/gef
-    makeWrapper ${gdb}/bin/gdb $out/bin/gef \
+    makeWrapper ${gdb-binary} $out/bin/gef \
       --add-flags "-q -x $out/share/gef/gef.py" \
       --set NIX_PYTHONPATH ${pythonPath} \
       --prefix PATH : ${lib.makeBinPath [
