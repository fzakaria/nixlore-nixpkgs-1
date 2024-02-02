From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] babeltrace: Separate version-specific logic
Date: Fri, 02 Feb 2024 01:30:49 +0000
Message-ID: <285681.patch.caaccf000398@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/caaccf000398ac07304e53e1725c8382d01fbeba
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/babeltrace/common.nix          | 43 +++++++++++++++++++
 .../tools/misc/babeltrace/default.nix         | 32 --------------
 pkgs/development/tools/misc/babeltrace/v1.nix | 15 +++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 59 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/tools/misc/babeltrace/common.nix
 delete mode 100644 pkgs/development/tools/misc/babeltrace/default.nix
 create mode 100644 pkgs/development/tools/misc/babeltrace/v1.nix

diff --git a/pkgs/development/tools/misc/babeltrace/common.nix b/pkgs/development/tools/misc/babeltrace/common.nix
new file mode 100644
index 000000000000..48faf89b28f2
--- /dev/null
+++ b/pkgs/development/tools/misc/babeltrace/common.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchzip
+, autoreconfHook
+, pkg-config
+, glib
+, elfutils
+
+, version
+, hash
+}:
+
+args: stdenv.mkDerivation (finalAttrs: args // {
+  inherit version;
+
+  src = fetchzip {
+    url = "https://www.efficios.com/files/babeltrace/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    inherit hash;
+  };
+
+  # In 1.x, the pre-generated ./configure script uses an old autoconf version
+  # which breaks cross-compilation (replaces references to malloc with
+  # rpl_malloc).
+  # In 2.x, there is no pre-generated ./configure script.
+  # Re-generate with nixpkgs's autoconf. This requires glib to be present in
+  # nativeBuildInputs for its m4 macros to be present.
+  nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [ autoreconfHook pkg-config glib ];
+
+  buildInputs = args.buildInputs or [ ] ++ [ glib elfutils ];
+
+  # --enable-debug-info (default) requires the configure script to run host
+  # executables to determine the elfutils library version, which cannot be done
+  # while cross compiling.
+  configureFlags = args.configureFlags or [ ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-debug-info";
+
+  meta = with lib; {
+    description = "Command-line tool and library to read and convert LTTng tracefiles";
+    homepage = "https://www.efficios.com/babeltrace";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+})
diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
deleted file mode 100644
index 014d926eea3d..000000000000
--- a/pkgs/development/tools/misc/babeltrace/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, glib, libuuid, popt, elfutils }:
-
-stdenv.mkDerivation rec {
-  pname = "babeltrace";
-  version = "1.5.8";
-
-  src = fetchurl {
-    url = "https://www.efficios.com/files/babeltrace/${pname}-${version}.tar.bz2";
-    sha256 = "1hkg3phnamxfrhwzmiiirbhdgckzfkqwhajl0lmr1wfps7j47wcz";
-  };
-
-  # The pre-generated ./configure script uses an old autoconf version which
-  # breaks cross-compilation (replaces references to malloc with rpl_malloc).
-  # Re-generate with nixpkgs's autoconf. This requires glib to be present in
-  # nativeBuildInputs for its m4 macros to be present.
-  nativeBuildInputs = [ autoreconfHook glib pkg-config ];
-  buildInputs = [ glib libuuid popt elfutils ];
-
-  # --enable-debug-info (default) requires the configure script to run host
-  # executables to determine the elfutils library version, which cannot be done
-  # while cross compiling.
-  configureFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-debug-info";
-
-  meta = with lib; {
-    description = "Command-line tool and library to read and convert LTTng tracefiles";
-    homepage = "https://www.efficios.com/babeltrace";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-
-}
diff --git a/pkgs/development/tools/misc/babeltrace/v1.nix b/pkgs/development/tools/misc/babeltrace/v1.nix
new file mode 100644
index 000000000000..e74938de4aca
--- /dev/null
+++ b/pkgs/development/tools/misc/babeltrace/v1.nix
@@ -0,0 +1,15 @@
+{ callPackage
+, libuuid
+, popt
+}:
+
+callPackage ./common.nix
+{
+  version = "1.5.8";
+  hash = "sha256-n3ov/MfxG0oVZQAwo1KlnZctfTdODkxelRUcD4C02qw=";
+}
+{
+  pname = "babeltrace";
+
+  buildInputs = [ libuuid popt ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9eec87f62cb..fec8a8c3fa56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18447,7 +18447,7 @@ with pkgs;
 
   b4 = callPackage ../development/tools/b4 { };
 
-  babeltrace = callPackage ../development/tools/misc/babeltrace { };
+  babeltrace = callPackage ../development/tools/misc/babeltrace/v1.nix { };
 
   bam = callPackage ../development/tools/build-managers/bam { };
 
