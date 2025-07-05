From: "J. J. Ramsey" <jjramsey@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix indentation
Date: Sat, 05 Jul 2025 15:10:05 +0000
Message-ID: <422726.patch.578a897f6270@nixpkgs.nixlore.dev>
In-Reply-To: <422726@nixpkgs.nixlore.dev>
References: <422726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422726/commits/578a897f6270c441d68d3d64c0a553068e8cc267
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workrave/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index bec006507825..69acac3a04f0 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -86,14 +86,14 @@ stdenv.mkDerivation rec {
   patches = [ ./fix-workrave-paths.patch ];
 
   postPatch = ''
-     substituteInPlace frontend/applets/gnome-shell-45/src/extension.js \
-        --subst-var-by workrave_typelib_path "$out/lib/girepository-1.0"
+    substituteInPlace frontend/applets/gnome-shell-45/src/extension.js \
+       --subst-var-by workrave_typelib_path "$out/lib/girepository-1.0"
 
-     substituteInPlace backend/src/GSettingsConfigurator.cc \
-        frontend/applets/common/src/control.c \
-        frontend/applets/common/src/timerbox.c \
-        frontend/applets/indicator/src/indicator-workrave.c \
-        --subst-var-by workrave_schema_path ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+    substituteInPlace backend/src/GSettingsConfigurator.cc \
+       frontend/applets/common/src/control.c \
+       frontend/applets/common/src/timerbox.c \
+       frontend/applets/indicator/src/indicator-workrave.c \
+       --subst-var-by workrave_schema_path ${glib.makeSchemaPath "$out" "${pname}-${version}"}
   '';
 
   enableParallelBuilding = true;
