From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] zammad: move gem config to default gem config
Date: Mon, 27 Jan 2025 21:50:13 +0000
Message-ID: <377415.patch.80e16d87130a@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/80e16d87130a46b448a90a586f47012be9552d3b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix            | 25 -------------------
 .../ruby-modules/gem-config/default.nix       | 21 +++++++++++++++-
 2 files changed, 20 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index a3929ae1c010..81dcd5990978 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -5,13 +5,10 @@
   fetchFromGitHub,
   applyPatches,
   bundlerEnv,
-  defaultGemConfig,
   callPackage,
   procps,
   ruby,
   postgresql,
-  libpq,
-  imlib2,
   jq,
   moreutils,
   nodejs,
@@ -58,28 +55,6 @@ let
       "development"
       "postgres" # database
     ];
-    gemConfig = defaultGemConfig // {
-      pg = attrs: {
-        buildInputs = [ libpq ];
-      };
-      rszr = attrs: {
-        buildInputs = [
-          imlib2
-          imlib2.dev
-        ];
-        buildFlags = [ "--without-imlib2-config" ];
-      };
-      mini_racer = attrs: {
-        buildFlags = [
-          "--with-v8-dir=\"${nodejs.libv8}\""
-        ];
-        dontBuild = false;
-        postPatch = ''
-          substituteInPlace ext/mini_racer_extension/extconf.rb \
-            --replace Libv8.configure_makefile '$CPPFLAGS += " -x c++"; Libv8.configure_makefile'
-        '';
-      };
-    };
   };
 
 in
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index b945503f69aa..a6fcb8102a4e 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -27,7 +27,7 @@
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook3, atk
 , bundler, libsass, dart-sass, libexif, libselinux, libsepol, shared-mime-info, libthai, libdatrie
 , CoreServices, DarwinTools, cctools, libtool, discount, exiv2, libepoxy, libxkbcommon, libmaxminddb, libyaml
-, cargo, rustc, rustPlatform, libsysprof-capture
+, cargo, rustc, rustPlatform, libsysprof-capture, imlib2
 , autoSignDarwinBinariesHook
 }@args:
 
@@ -209,6 +209,17 @@ in
     '';
   };
 
+  mini_racer = attrs: {
+    buildFlags = [
+      "--with-v8-dir=\"${nodejs.libv8}\""
+    ];
+    dontBuild = false;
+    postPatch = ''
+      substituteInPlace ext/mini_racer_extension/extconf.rb \
+        --replace Libv8.configure_makefile '$CPPFLAGS += " -x c++"; Libv8.configure_makefile'
+    '';
+  };
+
   do_sqlite3 = attrs: {
     buildInputs = [ sqlite ];
   };
@@ -665,6 +676,14 @@ in
     buildInputs = [ libpq ];
   };
 
+  rszr = attrs: {
+    buildInputs = [
+      imlib2
+      imlib2.dev
+    ];
+    buildFlags = [ "--without-imlib2-config" ];
+  };
+
   psych = attrs: {
     buildInputs = [ libyaml ];
   };
