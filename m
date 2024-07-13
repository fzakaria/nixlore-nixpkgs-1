From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tomb: move to pkgs/by-name
Date: Sat, 13 Jul 2024 11:18:14 +0000
Message-ID: <326794.patch.88e8ae101aac@nixpkgs.nixlore.dev>
In-Reply-To: <326794@nixpkgs.nixlore.dev>
References: <326794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326794/commits/88e8ae101aacfe5b559cd7b229fac170b226b9df
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomb/package.nix        | 87 +++++++++++++++++++++++++
 pkgs/os-specific/linux/tomb/default.nix | 87 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 88 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/to/tomb/package.nix
 delete mode 100644 pkgs/os-specific/linux/tomb/default.nix

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
new file mode 100644
index 000000000000..94d7cf2b34a6
--- /dev/null
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -0,0 +1,87 @@
+{
+  coreutils,
+  cryptsetup,
+  e2fsprogs,
+  fetchFromGitHub,
+  file,
+  gawk,
+  getent,
+  gettext,
+  gnugrep,
+  gnupg,
+  lib,
+  libargon2,
+  lsof,
+  makeWrapper,
+  nix-update-script,
+  pinentry,
+  stdenvNoCC,
+  util-linux,
+  zsh,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tomb";
+  version = "2.11";
+
+  src = fetchFromGitHub {
+    owner = "dyne";
+    repo = "Tomb";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-H9etbodTKxROJAITbViQQ6tkEr9rKNITTHfsGGQbyR0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    pinentry
+    zsh
+  ];
+
+  postPatch = ''
+    # if not, it shows .tomb-wrapped when running
+    substituteInPlace tomb \
+      --replace-fail 'TOMBEXEC=$0' 'TOMBEXEC=tomb'
+  '';
+
+  installPhase = ''
+    install -Dm755 tomb $out/bin/tomb
+    install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
+
+    wrapProgram $out/bin/tomb \
+      --prefix PATH : $out/bin:${
+        lib.makeBinPath [
+          coreutils
+          cryptsetup
+          e2fsprogs
+          file
+          gawk
+          getent
+          gettext
+          gnugrep
+          gnupg
+          libargon2
+          lsof
+          pinentry
+          util-linux
+        ]
+      }
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "File encryption on GNU/Linux";
+    homepage = "https://www.dyne.org/software/tomb/";
+    changelog = "https://github.com/dyne/Tomb/blob/v${version}/ChangeLog.md";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "tomb";
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      anthonyroussel
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
deleted file mode 100644
index 94d7cf2b34a6..000000000000
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  coreutils,
-  cryptsetup,
-  e2fsprogs,
-  fetchFromGitHub,
-  file,
-  gawk,
-  getent,
-  gettext,
-  gnugrep,
-  gnupg,
-  lib,
-  libargon2,
-  lsof,
-  makeWrapper,
-  nix-update-script,
-  pinentry,
-  stdenvNoCC,
-  util-linux,
-  zsh,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "tomb";
-  version = "2.11";
-
-  src = fetchFromGitHub {
-    owner = "dyne";
-    repo = "Tomb";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-H9etbodTKxROJAITbViQQ6tkEr9rKNITTHfsGGQbyR0=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [
-    pinentry
-    zsh
-  ];
-
-  postPatch = ''
-    # if not, it shows .tomb-wrapped when running
-    substituteInPlace tomb \
-      --replace-fail 'TOMBEXEC=$0' 'TOMBEXEC=tomb'
-  '';
-
-  installPhase = ''
-    install -Dm755 tomb $out/bin/tomb
-    install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
-
-    wrapProgram $out/bin/tomb \
-      --prefix PATH : $out/bin:${
-        lib.makeBinPath [
-          coreutils
-          cryptsetup
-          e2fsprogs
-          file
-          gawk
-          getent
-          gettext
-          gnugrep
-          gnupg
-          libargon2
-          lsof
-          pinentry
-          util-linux
-        ]
-      }
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "File encryption on GNU/Linux";
-    homepage = "https://www.dyne.org/software/tomb/";
-    changelog = "https://github.com/dyne/Tomb/blob/v${version}/ChangeLog.md";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "tomb";
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      anthonyroussel
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f90e707a504..691b7dd5060b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40145,7 +40145,7 @@ with pkgs;
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
 
-  tomb = callPackage ../os-specific/linux/tomb {
+  tomb = callPackage ../by-name/to/tomb/package.nix {
     pinentry = pinentry-curses;
   };
 
