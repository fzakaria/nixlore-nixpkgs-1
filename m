From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkcon: init at 2.8
Date: Fri, 07 Mar 2025 10:05:15 +0000
Message-ID: <387843.patch.eba009248c51@nixpkgs.nixlore.dev>
In-Reply-To: <387843@nixpkgs.nixlore.dev>
References: <387843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387843/commits/eba009248c517da4ad7ceffe7efb26318b9c6041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkcon/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/tk/tkcon/package.nix

diff --git a/pkgs/by-name/tk/tkcon/package.nix b/pkgs/by-name/tk/tkcon/package.nix
new file mode 100644
index 000000000000..e7e83c259617
--- /dev/null
+++ b/pkgs/by-name/tk/tkcon/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  tclPackages,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tkcon";
+  version = "2.8";
+
+  src = fetchurl {
+    url = "https://chiselapp.com/user/bohagan/repository/TkCon/uv/tkcon-${finalAttrs.version}.tar.gz";
+    hash = "sha256-e3tbyFkp4yvM6tqHwoKszbeRztQMGLkigQN690LaTGc=";
+  };
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  configureFlags = [
+    # Do not use the Tcl interpreter store path as an install prefix
+    "--exec-prefix=$(out)"
+
+    "--with-tcl=${tclPackages.tcl}/lib"
+    "--with-tk=${tclPackages.tk}/lib"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tkcon";
+      desktopName = "tkcon";
+      exec = "tkcon";
+    })
+  ];
+
+  meta = {
+    description = "Enhanced Tcl/Tk Console for all Tk platforms";
+    homepage = "https://github.com/bohagan1/TkCon";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "tkcon";
+    inherit (tclPackages.tk.meta) platforms;
+  };
+})
