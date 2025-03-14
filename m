From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freebsd.zfsd: init
Date: Fri, 14 Mar 2025 00:51:42 +0000
Message-ID: <389699.patch.31e0550580d8@nixpkgs.nixlore.dev>
In-Reply-To: <389699@nixpkgs.nixlore.dev>
References: <389699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389699/commits/31e0550580d831aa2e9fe7807c288e8de22ad345
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix
new file mode 100644
index 000000000000..c5ca7aa1211b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix
@@ -0,0 +1,40 @@
+{
+  mkDerivation,
+  lib,
+  libgeom,
+  libzfs,
+  libdevdctl,
+  libsbuf,
+  libbsdxml,
+}:
+mkDerivation {
+  path = "cddl/usr.sbin/zfsd";
+  extraPaths = [
+    "sys/contrib/openzfs"
+  ];
+  clangFixup = false;
+  ouptuts = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  buildInputs = [
+    libgeom
+    libzfs
+    libdevdctl
+    libsbuf
+    libbsdxml
+  ];
+
+  MK_TESTS = "no";
+
+  meta = {
+    mainProgram = "zfsd";
+    platforms = lib.platforms.freebsd;
+    license = with lib.licenses; [
+      cddl
+      bsd2
+    ];
+  };
+}
