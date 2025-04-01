From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/72] Add wfs-tools package
Date: Tue, 01 Apr 2025 12:37:32 +0000
Message-ID: <395161.patch.dbf1bb2fbefb@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/dbf1bb2fbefb806d80e3c875cf8d56edb4a667f3
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixpkgs/default.nix                           |  8 ++++
 .../0001-Add-wfs-tools-package.patch          | 21 +++++++++
 .../tools/filesystems/wfs-tools/README.md     | 25 +++++++++++
 .../tools/filesystems/wfs-tools/default.nix   | 45 +++++++++++++++++++
 .../pkgs/tools/filesystems/wfs-tools/test.nix | 19 ++++++++
 nixpkgs/result                                |  1 +
 6 files changed, 119 insertions(+)
 create mode 100644 nixpkgs/default.nix
 create mode 100644 nixpkgs/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
 create mode 100644 nixpkgs/pkgs/tools/filesystems/wfs-tools/README.md
 create mode 100644 nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
 create mode 100644 nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
 create mode 120000 nixpkgs/result

diff --git a/nixpkgs/default.nix b/nixpkgs/default.nix
new file mode 100644
index 000000000000..2912521989cd
--- /dev/null
+++ b/nixpkgs/default.nix
@@ -0,0 +1,8 @@
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import <nixpkgs> { inherit system config; }
+}:
+
+{
+  wfs-tools = pkgs.callPackage ./pkgs/tools/filesystems/wfs-tools { };
+} 
\ No newline at end of file
diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch b/nixpkgs/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
new file mode 100644
index 000000000000..e219b04b0d3e
--- /dev/null
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
@@ -0,0 +1,21 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Hyphastorm <hyphastormdev@gmail.com>
+Date: Mon, 1 Apr 2024 00:00:00 +0000
+Subject: [PATCH] Add wfs-tools package
+
+---
+ pkgs/top-level/all-packages.nix | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
+index 000000000000..000000000000 100644
+--- a/pkgs/top-level/all-packages.nix
++++ b/pkgs/top-level/all-packages.nix
+@@ -1000,6 +1000,7 @@ with pkgs;
+   wfuzz = callPackage ../tools/security/wfuzz { };
+   wget = callPackage ../tools/networking/wget { };
+   wgetpaste = callPackage ../tools/networking/wgetpaste { };
++  wfs-tools = callPackage ../tools/filesystems/wfs-tools { };
+   wg-quick = callPackage ../tools/networking/wireguard-tools { };
+   wg-dynamic = callPackage ../tools/networking/wg-dynamic { };
+   wg-manage = callPackage ../tools/networking/wg-manage { }; 
\ No newline at end of file
diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/README.md b/nixpkgs/pkgs/tools/filesystems/wfs-tools/README.md
new file mode 100644
index 000000000000..c00e16ca5e73
--- /dev/null
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/README.md
@@ -0,0 +1,25 @@
+# wfs-tools
+
+Tools for working with Wii U WFS filesystem.
+
+## Usage
+
+The package provides several tools:
+
+- `wfs-fuse`: Mount WFS filesystems using FUSE
+- `wfs-extract`: Extract files from WFS images
+- `wfs-info`: Get information about WFS images
+- `wfs-reencryptor`: Reencrypt WFS images
+- `wfs-file-injector`: Inject files into WFS images
+
+## Example
+
+To mount a WFS filesystem:
+
+```bash
+wfs-fuse <device_file> <mountpoint> [--type <file type>] [--otp <otp_path> [--seeprom <sseeprom_path>]]
+```
+
+## License
+
+MIT License 
\ No newline at end of file
diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix b/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
new file mode 100644
index 000000000000..0c16fac5996f
--- /dev/null
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, fuse
+, unzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wfs-tools";
+  version = "1.2.3";
+
+  src = fetchurl {
+    url = "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
+    hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper unzip ];
+
+  buildInputs = [ fuse ];
+
+  unpackPhase = ''
+    mkdir -p $out/bin
+    unzip $src -d $out/bin
+    chmod +x $out/bin/wfs-*
+  '';
+
+  installPhase = ''
+    # Wrap binaries with proper library paths
+    for binary in $out/bin/wfs-*; do
+      mv "$binary" "$binary.unwrapped"
+      makeWrapper "$binary.unwrapped" "$binary" \
+        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ fuse ]}" \
+        --suffix PATH : "${lib.makeBinPath [ fuse ]}"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Tools for working with Wii U WFS filesystem";
+    homepage = "https://github.com/koolkdev/wfs-tools";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Hyphastorm ];
+    platforms = platforms.linux;
+  };
+} 
\ No newline at end of file
diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix b/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
new file mode 100644
index 000000000000..621966266245
--- /dev/null
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
@@ -0,0 +1,19 @@
+{ lib
+, stdenv
+, wfs-tools
+}:
+
+stdenv.mkDerivation {
+  name = "wfs-tools-test";
+
+  buildCommand = ''
+    # Test that all binaries are present and executable
+    ${wfs-tools}/bin/wfs-fuse --help
+    ${wfs-tools}/bin/wfs-extract --help
+    ${wfs-tools}/bin/wfs-info --help
+    ${wfs-tools}/bin/wfs-reencryptor --help
+    ${wfs-tools}/bin/wfs-file-injector --help
+
+    touch $out
+  '';
+} 
\ No newline at end of file
diff --git a/nixpkgs/result b/nixpkgs/result
new file mode 120000
index 000000000000..33bf6dddd801
--- /dev/null
+++ b/nixpkgs/result
@@ -0,0 +1 @@
+/nix/store/613liyvb028xmw46k52d1fcmhik2xr9a-wfs-tools-1.2.3
\ No newline at end of file
