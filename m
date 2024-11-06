From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] guestfs-tools: move to by-name
Date: Wed, 06 Nov 2024 11:09:16 +0000
Message-ID: <353995.patch.7d73149a1d97@nixpkgs.nixlore.dev>
In-Reply-To: <353995@nixpkgs.nixlore.dev>
References: <353995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353995/commits/7d73149a1d975178ca5d0cb82ca6043c6cf3101b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools/package.nix     | 123 ++++++++++++++++++
 .../virtualization/guestfs-tools/default.nix  | 123 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 123 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/gu/guestfs-tools/package.nix
 delete mode 100644 pkgs/tools/virtualization/guestfs-tools/default.nix

diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
new file mode 100644
index 000000000000..fddaa22a2dbf
--- /dev/null
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -0,0 +1,123 @@
+{ lib
+, stdenv
+, fetchurl
+, bash-completion
+, bison
+, cdrkit
+, cpio
+, curl
+, flex
+, getopt
+, glib
+, gnupg
+, hivex
+, jansson
+, libguestfs-with-appliance
+, libosinfo
+, libvirt
+, libxml2
+, makeWrapper
+, ncurses
+, ocamlPackages
+, openssl
+, pcre2
+, perlPackages
+, pkg-config
+, qemu
+, xz
+, gitUpdater
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guestfs-tools";
+  version = "1.52.2";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/guestfs-tools/${lib.versions.majorMinor finalAttrs.version}-stable/guestfs-tools-${finalAttrs.version}.tar.gz";
+    hash = "sha256-02khDS2NLG1QOSqswtDoqBX2Mg6sE/OiUoP9JFs4vTU=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cdrkit
+    cpio
+    flex
+    getopt
+    makeWrapper
+    pkg-config
+    qemu
+  ] ++
+  (with perlPackages; [
+    GetoptLong
+    libintl-perl
+    ModuleBuild
+    perl
+    Po4a
+  ]) ++
+  (with ocamlPackages; [
+    findlib
+    ocaml
+    ounit2
+  ]);
+
+  buildInputs = [
+    bash-completion
+    glib
+    hivex
+    jansson
+    libguestfs-with-appliance
+    libosinfo
+    libvirt
+    libxml2
+    ncurses
+    openssl
+    pcre2
+    xz
+  ];
+
+  postPatch = ''
+    # If it uses the executable name, then there's nothing we can do
+    # when wrapping to stop it looking in
+    # $out/etc/.virt-builder-wrapped, which won't exist.
+    substituteInPlace common/mlstdutils/std_utils.ml \
+        --replace Sys.executable_name '(Array.get Sys.argv 0)'
+  '';
+
+  preConfigure = ''
+    patchShebangs ocaml-dep.sh.in ocaml-link.sh.in run.in
+  '';
+
+  makeFlags = [
+    "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
+  ];
+
+  installFlags = [
+    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/virt-builder \
+      --argv0 virt-builder \
+      --prefix PATH : ${lib.makeBinPath [ curl gnupg ]}:$out/bin \
+      --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
+    wrapProgram $out/bin/virt-win-reg \
+      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
+  '';
+
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/libguestfs/guestfs-tools";
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Extra tools for accessing and modifying virtual machine disk images";
+    license = with lib.licenses; [ gpl2Plus lgpl21Plus ];
+    homepage = "https://libguestfs.org/";
+    changelog = "https://www.libguestfs.org/guestfs-tools-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
deleted file mode 100644
index fddaa22a2dbf..000000000000
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, bash-completion
-, bison
-, cdrkit
-, cpio
-, curl
-, flex
-, getopt
-, glib
-, gnupg
-, hivex
-, jansson
-, libguestfs-with-appliance
-, libosinfo
-, libvirt
-, libxml2
-, makeWrapper
-, ncurses
-, ocamlPackages
-, openssl
-, pcre2
-, perlPackages
-, pkg-config
-, qemu
-, xz
-, gitUpdater
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "guestfs-tools";
-  version = "1.52.2";
-
-  src = fetchurl {
-    url = "https://download.libguestfs.org/guestfs-tools/${lib.versions.majorMinor finalAttrs.version}-stable/guestfs-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-02khDS2NLG1QOSqswtDoqBX2Mg6sE/OiUoP9JFs4vTU=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    cdrkit
-    cpio
-    flex
-    getopt
-    makeWrapper
-    pkg-config
-    qemu
-  ] ++
-  (with perlPackages; [
-    GetoptLong
-    libintl-perl
-    ModuleBuild
-    perl
-    Po4a
-  ]) ++
-  (with ocamlPackages; [
-    findlib
-    ocaml
-    ounit2
-  ]);
-
-  buildInputs = [
-    bash-completion
-    glib
-    hivex
-    jansson
-    libguestfs-with-appliance
-    libosinfo
-    libvirt
-    libxml2
-    ncurses
-    openssl
-    pcre2
-    xz
-  ];
-
-  postPatch = ''
-    # If it uses the executable name, then there's nothing we can do
-    # when wrapping to stop it looking in
-    # $out/etc/.virt-builder-wrapped, which won't exist.
-    substituteInPlace common/mlstdutils/std_utils.ml \
-        --replace Sys.executable_name '(Array.get Sys.argv 0)'
-  '';
-
-  preConfigure = ''
-    patchShebangs ocaml-dep.sh.in ocaml-link.sh.in run.in
-  '';
-
-  makeFlags = [
-    "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
-  ];
-
-  installFlags = [
-    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    wrapProgram $out/bin/virt-builder \
-      --argv0 virt-builder \
-      --prefix PATH : ${lib.makeBinPath [ curl gnupg ]}:$out/bin \
-      --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
-    wrapProgram $out/bin/virt-win-reg \
-      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
-  '';
-
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/libguestfs/guestfs-tools";
-    rev-prefix = "v";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Extra tools for accessing and modifying virtual machine disk images";
-    license = with lib.licenses; [ gpl2Plus lgpl21Plus ];
-    homepage = "https://libguestfs.org/";
-    changelog = "https://www.libguestfs.org/guestfs-tools-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdf056feef01..ff3e500d1d4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1758,8 +1758,6 @@ with pkgs;
 
   grizzly = callPackage ../tools/misc/grizzly { };
 
-  guestfs-tools = callPackage ../tools/virtualization/guestfs-tools { };
-
   fabs = callPackage ../tools/backup/fabs { };
 
   fm = callPackage ../applications/file-managers/fm { };
