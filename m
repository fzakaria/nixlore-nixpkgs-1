From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freebsd.libdevdctl: init
Date: Fri, 14 Mar 2025 00:51:41 +0000
Message-ID: <389699.patch.4ba3d237aea2@nixpkgs.nixlore.dev>
In-Reply-To: <389699@nixpkgs.nixlore.dev>
References: <389699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389699/commits/4ba3d237aea2bcb98e484ecbccd813394e0aeec4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix
new file mode 100644
index 000000000000..0cf5421daead
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libdevdctl";
+  clangFixup = false;
+
+  outputs = [
+    "out"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
