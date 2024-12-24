From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.cffi: init at 2.0.3
Date: Tue, 24 Dec 2024 11:27:32 +0000
Message-ID: <367883.patch.12766e45af39@nixpkgs.nixlore.dev>
In-Reply-To: <367883@nixpkgs.nixlore.dev>
References: <367883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367883/commits/12766e45af39112458933c5e04b028711b0782cc
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cf/cffi/efscorrupted-euclean.patch        | 22 +++++++++
 .../tcl-modules/by-name/cf/cffi/package.nix   | 45 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/cf/cffi/efscorrupted-euclean.patch
 create mode 100644 pkgs/development/tcl-modules/by-name/cf/cffi/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/cf/cffi/efscorrupted-euclean.patch b/pkgs/development/tcl-modules/by-name/cf/cffi/efscorrupted-euclean.patch
new file mode 100644
index 000000000000..17ccf70c866b
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/cf/cffi/efscorrupted-euclean.patch
@@ -0,0 +1,22 @@
+--- a/tclh/include/errnoname.c
++++ b/tclh/include/errnoname.c
+@@ -394,7 +394,9 @@ char const * errnoname(int errno_)
+         [EFRAGS] = "EFRAGS",
+     #endif
+     #ifdef EFSCORRUPTED
++        #if !defined(EUCLEAN) || EFSCORRUPTED != EUCLEAN
+         [EFSCORRUPTED] = "EFSCORRUPTED",
++        #endif
+     #endif
+     #ifdef EFTYPE
+         [EFTYPE] = "EFTYPE",
+@@ -1813,7 +1815,9 @@ char const * errnoname(int errno_)
+         case EFRAGS: return "EFRAGS";
+     #endif
+     #ifdef EFSCORRUPTED
++        #if !defined(EUCLEAN) || EFSCORRUPTED != EUCLEAN
+         case EFSCORRUPTED: return "EFSCORRUPTED";
++        #endif
+     #endif
+     #ifdef EFTYPE
+         case EFTYPE: return "EFTYPE";
diff --git a/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix b/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix
new file mode 100644
index 000000000000..4d9b51e57592
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  libffi,
+  libuuid,
+}:
+
+mkTclDerivation (finalAttrs: {
+  pname = "cffi";
+  version = "2.0.3";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/magicsplat/cffi/cffi${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-IcoDZu2P+yafntDNeDZS3NSwFuRgZgIBZCLhCdIY+6g=";
+  };
+
+  strictDeps = true;
+
+  patches = [
+    # https://github.com/apnadkarni/tclh/pull/2
+    ./efscorrupted-euclean.patch
+  ];
+
+  buildInputs = [
+    libffi
+    libuuid
+  ];
+
+  configureFlags = [
+    "--disable-staticffi"
+  ];
+
+  tclRequiresCheck = [
+    "cffi"
+  ];
+
+  meta = {
+    description = "Foreign function interface (FFI) extension for Tcl";
+    downloadPage = "https://sourceforge.net/projects/magicsplat/files/cffi";
+    homepage = "https://cffi.magicsplat.com/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})
