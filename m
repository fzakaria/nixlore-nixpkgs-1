From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] tclvfs: init at 1.4-unstable-2023-11-23
Date: Thu, 22 Aug 2024 10:51:16 +0000
Message-ID: <336519.patch.dace98b7fc20@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/dace98b7fc20d0d52d2040ebf533b3e325d7f01b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclvfs/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/tc/tclvfs/package.nix

diff --git a/pkgs/by-name/tc/tclvfs/package.nix b/pkgs/by-name/tc/tclvfs/package.nix
new file mode 100644
index 000000000000..9ac69b5bb153
--- /dev/null
+++ b/pkgs/by-name/tc/tclvfs/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  tcl,
+  fetchzip,
+}:
+
+tcl.mkTclDerivation {
+  pname = "tclvfs";
+  version = "1.4-unstable-2023-11-23";
+
+  src = fetchzip {
+    url = "https://core.tcl-lang.org/tclvfs/tarball/8cdab08997fe82d8/tclvfs-8cdab08997fe82d8.tar.gz";
+    hash = "sha256-DzZ4Puwscbr0KarMyEKeah7jDJy7cfKNBbBSh0boaUw=";
+  };
+
+  meta = {
+    description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
+    homepage = "https://core.tcl.tk/tclvfs";
+    license = lib.licenses.tcltk;
+    longDescription = ''
+      The TclVfs project aims to provide an extension to the Tcl language which
+      allows Virtual Filesystems to be built using Tcl scripts only. It is also
+      a repository of such Tcl-implemented filesystems (metakit, zip, ftp, tar,
+      http, webdav, namespace, url)
+    '';
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
