From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add wfs-tools package
Date: Tue, 01 Apr 2025 13:09:10 +0000
Message-ID: <395173.patch.d9db649607a9@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/d9db649607a90cd6eb8098e539d032e3a7b2f438
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Add-wfs-tools-package.patch          | 21 ++++++++++
 pkgs/tools/filesystems/wfs-tools/README.md    | 25 ++++++++++++
 pkgs/tools/filesystems/wfs-tools/default.nix  | 40 +++++++++++++++++++
 pkgs/tools/filesystems/wfs-tools/test.nix     | 16 ++++++++
 4 files changed, 102 insertions(+)
 create mode 100644 pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
 create mode 100644 pkgs/tools/filesystems/wfs-tools/README.md
 create mode 100644 pkgs/tools/filesystems/wfs-tools/default.nix
 create mode 100644 pkgs/tools/filesystems/wfs-tools/test.nix

diff --git a/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch b/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
new file mode 100644
index 000000000000..e219b04b0d3e
--- /dev/null
+++ b/pkgs/tools/filesystems/wfs-tools/0001-Add-wfs-tools-package.patch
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
diff --git a/pkgs/tools/filesystems/wfs-tools/README.md b/pkgs/tools/filesystems/wfs-tools/README.md
new file mode 100644
index 000000000000..35ef6efedb86
--- /dev/null
+++ b/pkgs/tools/filesystems/wfs-tools/README.md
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
diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
new file mode 100644
index 000000000000..1b428114d14f
--- /dev/null
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, makeWrapper, fuse, unzip }:
+
+stdenv.mkDerivation rec {
+  pname = "wfs-tools";
+  version = "1.2.3";
+
+  src = fetchurl {
+    url =
+      "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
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
diff --git a/pkgs/tools/filesystems/wfs-tools/test.nix b/pkgs/tools/filesystems/wfs-tools/test.nix
new file mode 100644
index 000000000000..c0bc0e5d81b4
--- /dev/null
+++ b/pkgs/tools/filesystems/wfs-tools/test.nix
@@ -0,0 +1,16 @@
+{ lib, stdenv, wfs-tools }:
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
