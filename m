From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] glycin-loaders: init at 0.1.beta.2
Date: Tue, 21 Nov 2023 19:50:17 +0000
Message-ID: <269032.patch.449c35bd5ccd@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/449c35bd5ccd6c9bded59d30797e96a40968f9ad
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/sophie-h/glycin/-/commits/0.1.beta.2

This builds the "loaders" part of the project. This will be needed
for "glycin" the library, and will be needed for new loupe to actually
open any images.

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../gl/glycin-loaders/fix-glycin-paths.patch  | 13 ++++
 pkgs/by-name/gl/glycin-loaders/package.nix    | 70 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
 create mode 100644 pkgs/by-name/gl/glycin-loaders/package.nix

diff --git a/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
new file mode 100644
index 000000000000..87a6e4cab176
--- /dev/null
+++ b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/vendor/glycin/src/dbus.rs b/vendor/glycin/src/dbus.rs
+index aa5a876..4f37420 100644
+--- a/vendor/glycin/src/dbus.rs
++++ b/vendor/glycin/src/dbus.rs
+@@ -43,7 +43,7 @@ impl<'a> DecoderProcess<'a> {
+ 
+         let (bin, args, final_arg) = match sandbox_mechanism {
+             SandboxMechanism::Bwrap => (
+-                "bwrap".into(),
++                "@bwrap@".into(),
+                 vec![
+                     "--unshare-all",
+                     "--die-with-parent",
diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
new file mode 100644
index 000000000000..d52c518a37ee
--- /dev/null
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -0,0 +1,70 @@
+{ stdenv
+, lib
+, fetchurl
+, substituteAll
+, bubblewrap
+, cargo
+, git
+, meson
+, ninja
+, pkg-config
+, rustc
+, gtk4
+, cairo
+, libheif
+, libxml2
+, gnome
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glycin-loaders";
+  version = "0.1.beta.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glycin-loaders/${lib.versions.majorMinor finalAttrs.version}/glycin-loaders-${finalAttrs.version}.tar.xz";
+    hash = "sha256-GwxwHzMDVFWJTfmK/CEoICSLExJyuDv72/g1EOGciBM=";
+  };
+
+  patches = [
+    # Fix paths in glycin library.
+    # Not actually needed for this package since we are only building loaders
+    # and this patch is relevant just to apps that use the loaders
+    # but apply it here to ensure the patch continues to apply.
+    finalAttrs.passthru.glycinPathsPatch
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    git
+    meson
+    ninja
+    pkg-config
+    rustc
+  ];
+
+  buildInputs = [
+    gtk4 # for GdkTexture
+    cairo
+    libheif
+    libxml2 # for librsvg crate
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "glycin-loaders";
+    };
+
+    glycinPathsPatch = substituteAll {
+      src = ./fix-glycin-paths.patch;
+      bwrap = "${bubblewrap}/bin/bwrap";
+    };
+  };
+
+  meta = with lib; {
+    description = "Glycin loaders for several formats";
+    homepage = "https://gitlab.gnome.org/sophie-h/glycin";
+    maintainers = teams.gnome.members;
+    license = licenses.lgpl21Only;
+    platforms = platforms.linux;
+  };
+})
