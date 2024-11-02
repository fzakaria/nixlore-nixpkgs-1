From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden: allow build script to flipFuses
Date: Sat, 02 Nov 2024 20:59:25 +0000
Message-ID: <353215.patch.8d86649551b2@nixpkgs.nixlore.dev>
In-Reply-To: <353215@nixpkgs.nixlore.dev>
References: <353215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353215/commits/8d86649551b2211f5d4f00c05e613105f589ea8e
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apps/desktop/scripts/after-pack.js calls flipFuses, which will attempt
to alter the bitwarden/electron binary. This fails because this binary
was copied from /nix/store, which doesn't have write permission. After
copying the patch will chmod the binary to be writable.
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix          |  1 +
 .../bitwarden-desktop/writable-electron-binary.patch   | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 53b29ba7e623..e54b4f55aa05 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -46,6 +46,7 @@ in buildNpmPackage rec {
 
   patches = [
     ./electron-builder-package-lock.patch
+    ./writable-electron-binary.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch b/pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch
new file mode 100644
index 000000000000..37a275f464ee
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch
@@ -0,0 +1,10 @@
+--- result/apps/desktop/scripts/after-pack.js	1970-01-01 01:00:01.000000000 +0100
++++ source/apps/desktop/scripts/after-pack.js	2024-11-02 21:38:58.691351376 +0100
+@@ -126,6 +126,7 @@
+     : context.packager.appInfo.productFilename; // .toLowerCase() to accomodate Linux file named `name` but productFileName is `Name` -- Replaces '-dev' because on Linux the executable name is `name` even for the DEV builds
+ 
+   const electronBinaryPath = path.join(context.appOutDir, `${executableName}${ext}`);
++  fse.chmodSync(electronBinaryPath, "755");
+ 
+   console.log("## Adding fuses to the electron binary", electronBinaryPath);
+ 
