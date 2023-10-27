From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] libkrb5: fix shell quoting
Date: Fri, 27 Oct 2023 11:34:04 +0000
Message-ID: <263773.patch.44216e87ffbe@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/44216e87ffbe2986d7b48fb3a031c02d12498c3d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kerberos/krb5.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 08d0ffae8f9d..7e51355db169 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -63,6 +63,10 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace config/shlib.conf \
         --replace "'ld " "'${stdenv.cc.targetPrefix}ld "
+
+    if [ -z "$__structuredAttrs" ]; then
+      libFolders=(''${libFolders[*]})
+    fi
   '';
 
   libFolders = [ "util" "include" "lib" "build-tools" ];
@@ -71,7 +75,7 @@ stdenv.mkDerivation rec {
     runHook preBuild
 
     MAKE="make -j $NIX_BUILD_CORES"
-    for folder in $libFolders; do
+    for folder in "''${libFolders[@]}"; do
       $MAKE -C $folder
     done
 
@@ -83,7 +87,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p "$out"/{bin,sbin,lib/pkgconfig,share/{et,man/man1}} \
       "$dev"/include/{gssapi,gssrpc,kadm5,krb5}
-    for folder in $libFolders; do
+
+    for folder in "''${libFolders[@]}"; do
       $MAKE -C $folder install
     done
 
