From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fac-build: Migrate to by-name
Date: Sun, 27 Apr 2025 14:05:43 +0000
Message-ID: <402299.patch.e4f0797df65a@nixpkgs.nixlore.dev>
In-Reply-To: <402299@nixpkgs.nixlore.dev>
References: <402299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402299/commits/e4f0797df65af32f3ea7e441907870270f71f120
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate to new darwin sdk pattern.

Refactor meta
---
 pkgs/by-name/fa/fac-build/package.nix         | 58 ++++++++++++++++++
 .../tools/build-managers/fac/default.nix      | 60 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 58 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/fa/fac-build/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/fac/default.nix

diff --git a/pkgs/by-name/fa/fac-build/package.nix b/pkgs/by-name/fa/fac-build/package.nix
new file mode 100644
index 000000000000..518638f2b2e0
--- /dev/null
+++ b/pkgs/by-name/fa/fac-build/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  git,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fac-build";
+  version = "0.5.4";
+
+  src = fetchCrate {
+    inherit version;
+    crateName = "fac";
+    hash = "sha256-+JJVuKUdnjJoQJ4a2EE0O6jZdVoFxPwbPgfD2LfiDPI=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-+2j6xH1Ww1WOLfbjknUPvCmYLAl4W3Zp/mQTaL0qnv0=";
+
+  # fac includes a unit test called ls_files_works which assumes it's
+  # running in a git repo. Nix's sandbox runs cargo build outside git,
+  # so this test won't work.
+  checkFlags = [ "--skip=ls_files_works" ];
+
+  # fac calls git at runtime, expecting it to be in the PATH,
+  # so we need to patch it to call git by absolute path instead.
+  postPatch = ''
+    substituteInPlace src/git.rs \
+        --replace 'std::process::Command::new("git")' \
+        'std::process::Command::new("${git}/bin/git")'
+    substituteInPlace tests/lib.rs \
+        --replace 'std::process::Command::new("git")' \
+        'std::process::Command::new("${git}/bin/git")'
+  '';
+
+  meta = {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = ''
+      A build system that uses ptrace to handle dependencies automatically
+    '';
+    longDescription = ''
+      Fac is a general-purpose build system inspired by make that utilizes
+      ptrace to ensure that all dependences are enumerated and that all
+      source files are added to a (git) repo. An important feature of fac
+      is that it automatically handles dependencies, rather than either
+      complaining about them or giving an incorrect build. Currently, fac
+      only runs on linux systems, but on those systems it is incredibly
+      easy to use!
+    '';
+    homepage = "https://physics.oregonstate.edu/~roundyd/fac";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.dpercy ];
+    mainProgram = "fac";
+  };
+}
diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
deleted file mode 100644
index c889f7994c59..000000000000
--- a/pkgs/development/tools/build-managers/fac/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchCrate,
-  git,
-  CoreServices,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "fac-build";
-  version = "0.5.4";
-
-  src = fetchCrate {
-    inherit version;
-    crateName = "fac";
-    hash = "sha256-+JJVuKUdnjJoQJ4a2EE0O6jZdVoFxPwbPgfD2LfiDPI=";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-+2j6xH1Ww1WOLfbjknUPvCmYLAl4W3Zp/mQTaL0qnv0=";
-
-  # fac includes a unit test called ls_files_works which assumes it's
-  # running in a git repo. Nix's sandbox runs cargo build outside git,
-  # so this test won't work.
-  checkFlags = [ "--skip=ls_files_works" ];
-
-  # fac calls git at runtime, expecting it to be in the PATH,
-  # so we need to patch it to call git by absolute path instead.
-  postPatch = ''
-    substituteInPlace src/git.rs \
-        --replace 'std::process::Command::new("git")' \
-        'std::process::Command::new("${git}/bin/git")'
-    substituteInPlace tests/lib.rs \
-        --replace 'std::process::Command::new("git")' \
-        'std::process::Command::new("${git}/bin/git")'
-  '';
-
-  meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = ''
-      A build system that uses ptrace to handle dependencies automatically
-    '';
-    longDescription = ''
-      Fac is a general-purpose build system inspired by make that utilizes
-      ptrace to ensure that all dependences are enumerated and that all
-      source files are added to a (git) repo. An important feature of fac
-      is that it automatically handles dependencies, rather than either
-      complaining about them or giving an incorrect build. Currently, fac
-      only runs on linux systems, but on those systems it is incredibly
-      easy to use!
-    '';
-    homepage = "https://physics.oregonstate.edu/~roundyd/fac";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dpercy ];
-    mainProgram = "fac";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af829b484a35..335f8ec4e7ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19176,10 +19176,6 @@ with pkgs;
 
   inherit (callPackage ../applications/misc/zettlr { }) zettlr;
 
-  fac-build = callPackage ../development/tools/build-managers/fac {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   zrythm = callPackage ../applications/audio/zrythm {
     inherit (plasma5Packages) breeze-icons;
   };
