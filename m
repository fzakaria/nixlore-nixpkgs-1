From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] g-wrap: migrate to by-name
Date: Fri, 04 Oct 2024 12:36:13 +0000
Message-ID: <346423.patch.3a76aa988a53@nixpkgs.nixlore.dev>
In-Reply-To: <346423@nixpkgs.nixlore.dev>
References: <346423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346423/commits/3a76aa988a53bd50647ed8412b37b57b0ef3ea8c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And green-alias it to gwrap.
---
 pkgs/by-name/g-/g-wrap/package.nix            | 37 +++++++++++++++++++
 .../tools/guile/g-wrap/default.nix            | 37 -------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 39 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/g-/g-wrap/package.nix
 delete mode 100644 pkgs/development/tools/guile/g-wrap/default.nix

diff --git a/pkgs/by-name/g-/g-wrap/package.nix b/pkgs/by-name/g-/g-wrap/package.nix
new file mode 100644
index 000000000000..83028d8fb2e2
--- /dev/null
+++ b/pkgs/by-name/g-/g-wrap/package.nix
@@ -0,0 +1,37 @@
+{ fetchurl, lib, stdenv, guile, guile-lib, libffi, pkg-config, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "g-wrap";
+  version = "1.9.15";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0ak0bha37dfpj9kmyw1r8fj8nva639aw5xr66wr5gd3l1rqf5xhg";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # Note: Glib support is optional, but it's quite useful (e.g., it's used by
+  # Guile-GNOME).
+  buildInputs = [ guile glib guile-lib ];
+
+  propagatedBuildInputs = [ libffi ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Wrapper generator for Guile";
+    mainProgram = "g-wrap-config";
+    longDescription = ''
+      G-Wrap is a tool (and Guile library) for generating function wrappers for
+      inter-language calls.  It currently only supports generating Guile
+      wrappers for C functions.
+    '';
+    homepage = "https://www.nongnu.org/g-wrap/";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/guile/g-wrap/default.nix b/pkgs/development/tools/guile/g-wrap/default.nix
deleted file mode 100644
index 83028d8fb2e2..000000000000
--- a/pkgs/development/tools/guile/g-wrap/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ fetchurl, lib, stdenv, guile, guile-lib, libffi, pkg-config, glib }:
-
-stdenv.mkDerivation rec {
-  pname = "g-wrap";
-  version = "1.9.15";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0ak0bha37dfpj9kmyw1r8fj8nva639aw5xr66wr5gd3l1rqf5xhg";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  # Note: Glib support is optional, but it's quite useful (e.g., it's used by
-  # Guile-GNOME).
-  buildInputs = [ guile glib guile-lib ];
-
-  propagatedBuildInputs = [ libffi ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Wrapper generator for Guile";
-    mainProgram = "g-wrap-config";
-    longDescription = ''
-      G-Wrap is a tool (and Guile library) for generating function wrappers for
-      inter-language calls.  It currently only supports generating Guile
-      wrappers for C functions.
-    '';
-    homepage = "https://www.nongnu.org/g-wrap/";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4077bd7c430c..fb21c8757ac0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17853,7 +17853,8 @@ with pkgs;
 
   guile-hall = callPackage ../development/tools/guile/guile-hall { };
 
-  gwrap = callPackage ../development/tools/guile/g-wrap {
+  gwrap = g-wrap;
+  g-wrap = callPackage ../by-name/g-/g-wrap/package.nix {
     guile = guile_2_2;
   };
 
