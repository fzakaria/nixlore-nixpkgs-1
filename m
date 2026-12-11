From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: use openjdk25
Date: Fri, 11 Dec 2026 17:33:42 +0000
Message-ID: <600925.patch.cae243ca04aa@nixpkgs.nixlore.dev>
In-Reply-To: <600925@nixpkgs.nixlore.dev>
References: <600925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600925/commits/cae243ca04aa09ae089437d8d14e72ef02cac59d
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index afb59dfe707a..2abeaf06b5c5 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   undmg,
   makeWrapper,
-  openjdk21,
+  openjdk25,
   gnused,
   autoPatchelfHook,
   darwin,
@@ -88,8 +88,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         mkdir -p $out/opt/dbeaver $out/bin
         cp -r * $out/opt/dbeaver
         makeWrapper $out/opt/dbeaver/dbeaver $out/bin/dbeaver \
-          --prefix PATH : "${openjdk21}/bin" \
-          --set JAVA_HOME "${openjdk21.home}" \
+          --prefix PATH : "${openjdk25}/bin" \
+          --set JAVA_HOME "${openjdk25.home}" \
           --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
           --prefix LD_LIBRARY_PATH : "$out/lib:${
             lib.makeLibraryPath [
@@ -121,8 +121,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         mkdir -p $out/{Applications/dbeaver.app,bin}
         cp -R . $out/Applications/dbeaver.app
         wrapProgram $out/Applications/dbeaver.app/Contents/MacOS/dbeaver \
-          --prefix PATH : "${openjdk21}/bin" \
-          --set JAVA_HOME "${openjdk21.home}"
+          --prefix PATH : "${openjdk25}/bin" \
+          --set JAVA_HOME "${openjdk25.home}"
         makeWrapper $out/{Applications/dbeaver.app/Contents/MacOS/dbeaver,bin/dbeaver}
 
         runHook postInstall
