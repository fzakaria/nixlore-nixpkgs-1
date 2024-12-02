From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cplex: move doc and license to share, remove uninstall dir
Date: Mon, 02 Dec 2024 14:19:29 +0000
Message-ID: <361105.patch.b48264149ace@nixpkgs.nixlore.dev>
In-Reply-To: <361105@nixpkgs.nixlore.dev>
References: <361105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361105/commits/b48264149acecc5b4e43679d0c758f70e874c387
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cplex/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 9b0bbcfdd244..27568cdb2144 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
       $out/cpoptimizer/bin/x86-64_linux/cpoptimizer\
       $out/bin
 
+    mkdir -p $out/share/doc
+    mv $out/doc $out/share/doc/$name
+
+    mkdir -p $out/share/licenses
+    mv $out/license $out/share/licenses/$name
+
     runHook postInstall
   '';
 
@@ -64,6 +70,8 @@ stdenv.mkDerivation rec {
   in ''
     runHook preFixup
 
+    rm -r $out/Uninstall
+
     interpreter=${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
 
     for pgm in $out/opl/bin/x86-64_linux/oplrun $out/opl/bin/x86-64_linux/oplrunjava $out/opl/oplide/oplide;
