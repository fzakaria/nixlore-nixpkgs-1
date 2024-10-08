From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] blueprint-compiler: move to by-name
Date: Tue, 08 Oct 2024 10:11:04 +0000
Message-ID: <347265.patch.679619e8a3fb@nixpkgs.nixlore.dev>
In-Reply-To: <347265@nixpkgs.nixlore.dev>
References: <347265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347265/commits/679619e8a3fb9e4816345e435f4b763ed732b015
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bl/blueprint-compiler/package.nix | 73 +++++++++++++++++++
 .../compilers/blueprint/default.nix           | 73 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/bl/blueprint-compiler/package.nix
 delete mode 100644 pkgs/development/compilers/blueprint/default.nix

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
new file mode 100644
index 000000000000..95903e2e76d1
--- /dev/null
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -0,0 +1,73 @@
+{ dbus
+, fetchFromGitLab
+, gobject-introspection
+, lib
+, libadwaita
+, meson
+, ninja
+, python3
+, stdenv
+, testers
+, xvfb-run
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blueprint-compiler";
+  version = "0.12.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "jwestman";
+    repo = "blueprint-compiler";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pvYSFCiYynH3E6QOTu4RfG+6eucq++yiRu75qucSlZU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    libadwaita
+    (python3.withPackages (ps: with ps; [
+      pygobject3
+    ]))
+  ];
+
+  propagatedBuildInputs = [
+    # For setup hook, so that the compiler can find typelib files
+    gobject-introspection
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    xvfb-run
+  ];
+
+  # requires xvfb-run
+  doCheck = !stdenv.hostPlatform.isDarwin
+  && false;  # tests time out
+
+  checkPhase = ''
+    runHook preCheck
+
+    xvfb-run dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      meson test --no-rebuild --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = with lib; {
+    description = "Markup language for GTK user interface files";
+    mainProgram = "blueprint-compiler";
+    homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ benediktbroich ranfdev ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
deleted file mode 100644
index 95903e2e76d1..000000000000
--- a/pkgs/development/compilers/blueprint/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ dbus
-, fetchFromGitLab
-, gobject-introspection
-, lib
-, libadwaita
-, meson
-, ninja
-, python3
-, stdenv
-, testers
-, xvfb-run
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "blueprint-compiler";
-  version = "0.12.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "jwestman";
-    repo = "blueprint-compiler";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-pvYSFCiYynH3E6QOTu4RfG+6eucq++yiRu75qucSlZU=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  buildInputs = [
-    libadwaita
-    (python3.withPackages (ps: with ps; [
-      pygobject3
-    ]))
-  ];
-
-  propagatedBuildInputs = [
-    # For setup hook, so that the compiler can find typelib files
-    gobject-introspection
-  ];
-
-  nativeCheckInputs = [
-    dbus
-    xvfb-run
-  ];
-
-  # requires xvfb-run
-  doCheck = !stdenv.hostPlatform.isDarwin
-  && false;  # tests time out
-
-  checkPhase = ''
-    runHook preCheck
-
-    xvfb-run dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --no-rebuild --print-errorlogs
-
-    runHook postCheck
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = with lib; {
-    description = "Markup language for GTK user interface files";
-    mainProgram = "blueprint-compiler";
-    homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ benediktbroich ranfdev ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30f69d6fbd2f..41ca097f847a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14373,8 +14373,6 @@ with pkgs;
     inherit (python3Packages) filecheck;
   };
 
-  blueprint-compiler = callPackage ../development/compilers/blueprint { };
-
   bluespec = callPackage ../development/compilers/bluespec {
     gmp-static = gmp.override { withStatic = true; };
   };
