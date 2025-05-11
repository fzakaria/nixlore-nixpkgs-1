From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mc: move to by-name
Date: Sun, 11 May 2025 04:04:20 +0000
Message-ID: <406053.patch.0dca53864b95@nixpkgs.nixlore.dev>
In-Reply-To: <406053@nixpkgs.nixlore.dev>
References: <406053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406053/commits/0dca53864b950d5a4cdb09c0a5bb4caaa457c210
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/file-managers/mc/default.nix | 110 ------------------
 pkgs/by-name/mc/mc/package.nix                | 110 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 110 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/mc/default.nix
 create mode 100644 pkgs/by-name/mc/mc/package.nix

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
deleted file mode 100644
index 4174e5bc82e7..000000000000
--- a/pkgs/applications/file-managers/mc/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-  pkg-config,
-  glib,
-  gpm,
-  file,
-  e2fsprogs,
-  libICE,
-  perl,
-  zip,
-  unzip,
-  gettext,
-  slang,
-  libssh2,
-  openssl,
-  coreutils,
-  autoSignDarwinBinariesHook,
-  x11Support ? true,
-  libX11,
-
-  # updater only
-  writeScript,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mc";
-  version = "4.8.33";
-
-  src = fetchurl {
-    url = "https://ftp.osuosl.org/pub/midnightcommander/${pname}-${version}.tar.xz";
-    hash = "sha256-yuFJ1C+ETlGF2MgdfbOROo+iFMZfhSIAqdiWtGivFkw=";
-  };
-
-  nativeBuildInputs =
-    [
-      pkg-config
-      unzip
-    ]
-    # The preFixup hook rewrites the binary, which invaliates the code
-    # signature. Add the fixup hook to sign the output.
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
-    ];
-
-  buildInputs =
-    [
-      file
-      gettext
-      glib
-      libICE
-      libssh2
-      openssl
-      slang
-      zip
-    ]
-    ++ lib.optionals x11Support [ libX11 ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      e2fsprogs
-      gpm
-    ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    # used for vfs helpers at run time:
-    "PERL=${perl}/bin/perl"
-    # used for .hlp generation at build time:
-    "PERL_FOR_BUILD=${buildPackages.perl}/bin/perl"
-
-    # configure arguments have a bunch of build-only dependencies.
-    # Avoid their retention in final closure.
-    "--disable-configure-args"
-  ];
-
-  postPatch = ''
-    substituteInPlace src/filemanager/ext.c \
-      --replace /bin/rm ${coreutils}/bin/rm
-  '';
-
-  postFixup = lib.optionalString ((!stdenv.hostPlatform.isDarwin) && x11Support) ''
-    # libX11.so is loaded dynamically so autopatch doesn't detect it
-    patchelf \
-      --add-needed ${libX11}/lib/libX11.so \
-      $out/bin/mc
-  '';
-
-  passthru.updateScript = writeScript "update-mc" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-    set -eu -o pipefail
-
-    # Expect the text in format of "Current version is: 4.8.27; ...".
-    new_version="$(curl -s https://midnight-commander.org/ | pcregrep -o1 'Current version is: (([0-9]+\.?)+);')"
-    update-source-version mc "$new_version"
-  '';
-
-  meta = with lib; {
-    description = "File Manager and User Shell for the GNU Project, known as Midnight Commander";
-    downloadPage = "https://ftp.osuosl.org/pub/midnightcommander/";
-    homepage = "https://midnight-commander.org";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sander ];
-    platforms = with platforms; linux ++ darwin;
-    mainProgram = "mc";
-  };
-}
diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
new file mode 100644
index 000000000000..76e563bbbb21
--- /dev/null
+++ b/pkgs/by-name/mc/mc/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  pkg-config,
+  glib,
+  gpm,
+  file,
+  e2fsprogs,
+  libICE,
+  perl,
+  zip,
+  unzip,
+  gettext,
+  slang,
+  libssh2,
+  openssl,
+  coreutils,
+  darwin,
+  x11Support ? true,
+  libX11,
+
+  # updater only
+  writeScript,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mc";
+  version = "4.8.33";
+
+  src = fetchurl {
+    url = "https://ftp.osuosl.org/pub/midnightcommander/${pname}-${version}.tar.xz";
+    hash = "sha256-yuFJ1C+ETlGF2MgdfbOROo+iFMZfhSIAqdiWtGivFkw=";
+  };
+
+  nativeBuildInputs =
+    [
+      pkg-config
+      unzip
+    ]
+    # The preFixup hook rewrites the binary, which invaliates the code
+    # signature. Add the fixup hook to sign the output.
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      darwin.autoSignDarwinBinariesHook
+    ];
+
+  buildInputs =
+    [
+      file
+      gettext
+      glib
+      libICE
+      libssh2
+      openssl
+      slang
+      zip
+    ]
+    ++ lib.optionals x11Support [ libX11 ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      e2fsprogs
+      gpm
+    ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    # used for vfs helpers at run time:
+    "PERL=${perl}/bin/perl"
+    # used for .hlp generation at build time:
+    "PERL_FOR_BUILD=${buildPackages.perl}/bin/perl"
+
+    # configure arguments have a bunch of build-only dependencies.
+    # Avoid their retention in final closure.
+    "--disable-configure-args"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/filemanager/ext.c \
+      --replace /bin/rm ${coreutils}/bin/rm
+  '';
+
+  postFixup = lib.optionalString ((!stdenv.hostPlatform.isDarwin) && x11Support) ''
+    # libX11.so is loaded dynamically so autopatch doesn't detect it
+    patchelf \
+      --add-needed ${libX11}/lib/libX11.so \
+      $out/bin/mc
+  '';
+
+  passthru.updateScript = writeScript "update-mc" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+    set -eu -o pipefail
+
+    # Expect the text in format of "Current version is: 4.8.27; ...".
+    new_version="$(curl -s https://midnight-commander.org/ | pcregrep -o1 'Current version is: (([0-9]+\.?)+);')"
+    update-source-version mc "$new_version"
+  '';
+
+  meta = with lib; {
+    description = "File Manager and User Shell for the GNU Project, known as Midnight Commander";
+    downloadPage = "https://ftp.osuosl.org/pub/midnightcommander/";
+    homepage = "https://midnight-commander.org";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ sander ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "mc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ff7b7613ced..a32c295c8ba3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1528,10 +1528,6 @@ with pkgs;
     inherit (libsForQt5) libqtpas wrapQtAppsHook;
   };
 
-  mc = callPackage ../applications/file-managers/mc {
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-
   vifm-full = vifm.override {
     mediaSupport = true;
     inherit lib udisks2 python3;
