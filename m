From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ant: change ant home to $out/share
Date: Fri, 22 Nov 2024 17:27:34 +0000
Message-ID: <358204.patch.df901165cd95@nixpkgs.nixlore.dev>
In-Reply-To: <358204@nixpkgs.nixlore.dev>
References: <358204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358204/commits/df901165cd95d7183af191eeff8b4fb75c48ec85
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything in the Ant home is platform-agnostic (JARs),
so it should go to $out/share.

Debian puts the Ant home into /usr/share as well, so this
is not unprecedented:
https://salsa.debian.org/java-team/ant/-/blob/31d9fc0a76ac991509fcfc537ffc3dbf61ebc41d/debian/README.Debian

Fedora does too:
https://src.fedoraproject.org/rpms/ant/blob/20b8a9a5596a5fd2b12c1d6f922f4502450db674/f/ant.spec#_39

And Arch Linux:
https://gitlab.archlinux.org/archlinux/packaging/packages/ant/-/blob/e8e0ddb82105f16cd7d8153091c2c6f527d9b371/PKGBUILD#L59

And Gentoo:
https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-java/ant/ant-1.10.15.ebuild?id=55bcd350a89469eac0af4bfafe464050d01154e0#n381

And probably more, I stopped looking :)
---
 pkgs/by-name/an/ant/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index 1209746f7a78..073c14a0b57e 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -24,27 +24,27 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   installPhase = ''
-    mkdir -p $out/bin $out/lib/ant
-    mv * $out/lib/ant/
+    mkdir -p $out/bin $out/share/ant
+    mv * $out/share/ant/
 
     # Get rid of the manual (35 MiB).  Maybe we should put this in a
     # separate output.  Keep the antRun script since it's vanilla sh
     # and needed for the <exec/> task (but since we set ANT_HOME to
     # a weird value, we have to move antRun to a weird location).
     # Get rid of the other Ant scripts since we provide our own.
-    mv $out/lib/ant/bin/antRun $out/bin/
-    rm -rf $out/lib/ant/{manual,bin,WHATSNEW}
-    mkdir $out/lib/ant/bin
-    mv $out/bin/antRun $out/lib/ant/bin/
+    mv $out/share/ant/bin/antRun $out/bin/
+    rm -rf $out/share/ant/{manual,bin,WHATSNEW}
+    mkdir $out/share/ant/bin
+    mv $out/bin/antRun $out/share/ant/bin/
 
     # Install ant-contrib.
     unpackFile $contrib
-    cp -p ant-contrib/ant-contrib-*.jar $out/lib/ant/lib/
+    cp -p ant-contrib/ant-contrib-*.jar $out/share/ant/lib/
 
     cat >> $out/bin/ant <<EOF
     #! ${stdenv.shell} -e
 
-    ANT_HOME=$out/lib/ant
+    ANT_HOME=$out/share/ant
 
     # Find the JDK by looking for javac.  As a fall-back, find the
     # JRE by looking for java.  The latter allows just the JRE to be
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    home = "${finalAttrs.finalPackage}/lib/ant";
+    home = "${finalAttrs.finalPackage}/share/ant";
     updateScript = gitUpdater {
       rev-prefix = "rel/";
       url = "https://gitbox.apache.org/repos/asf/ant";
