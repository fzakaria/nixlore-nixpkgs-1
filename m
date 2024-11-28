From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] cinnamon-common: 6.2.9 -> 6.4.1
Date: Thu, 28 Nov 2024 14:18:34 +0000
Message-ID: <359855.patch.7392ad0ac211@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855/commits/7392ad0ac211623b44492e79b561043d800f5fef
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/compare/6.2.9...6.4.1
---
 pkgs/by-name/ci/cinnamon-common/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-common/package.nix b/pkgs/by-name/ci/cinnamon-common/package.nix
index 538884f8278c..1f9410611301 100644
--- a/pkgs/by-name/ci/cinnamon-common/package.nix
+++ b/pkgs/by-name/ci/cinnamon-common/package.nix
@@ -9,6 +9,7 @@
 , cjs
 , evolution-data-server
 , fetchFromGitHub
+, gcr
 , gdk-pixbuf
 , gettext
 , libgnomekbd
@@ -18,6 +19,7 @@
 , gtk3
 , intltool
 , json-glib
+, libsecret
 , libstartup_notification
 , libXtst
 , libXdamage
@@ -71,13 +73,13 @@ in
 # TODO (after 25.05 branch-off): Rename to pkgs.cinnamon
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
-  version = "6.2.9";
+  version = "6.4.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon";
     rev = version;
-    hash = "sha256-CW87zZogjdTOCp6mx5ctV6T9YQVQGo3yw0lPTkiCNkE=";
+    hash = "sha256-xkM6t1AiFpfAJOUEP2eeWBtYLQa36FNxrpPiRgHot3w=";
   };
 
   patches = [
@@ -94,11 +96,13 @@ stdenv.mkDerivation rec {
     cjs
     dbus
     evolution-data-server # for calendar-server
+    gcr
     gdk-pixbuf
     glib
     gsound
     gtk3
     json-glib
+    libsecret
     libstartup_notification
     libXtst
     libXdamage
@@ -136,6 +140,7 @@ stdenv.mkDerivation rec {
     intltool
     gtk-doc
     perl
+    python3.pkgs.libsass # for pysassc
     python3.pkgs.wrapPython
     pkg-config
   ];
@@ -160,12 +165,13 @@ stdenv.mkDerivation rec {
       substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
       substituteInPlace ./modules/cs_keyboard.py          --replace-fail "/usr/bin/cinnamon-dbus-command" "$out/bin/cinnamon-dbus-command"
       substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
+      substituteInPlace ./modules/cs_user.py              --replace-fail "/usr/bin/passwd" "/run/wrappers/bin/passwd"
     popd
 
     substituteInPlace ./files/usr/bin/cinnamon-session-{cinnamon,cinnamon2d} \
       --replace-fail "exec cinnamon-session" "exec ${cinnamon-session}/bin/cinnamon-session"
 
-    patchShebangs src/data-to-c.pl
+    patchShebangs src/data-to-c.pl data/theme/parse-sass.sh
   '';
 
   postInstall = ''
