From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.fstat: init
Date: Wed, 12 Feb 2025 04:39:01 +0000
Message-ID: <381355.patch.1329dc05c535@nixpkgs.nixlore.dev>
In-Reply-To: <381355@nixpkgs.nixlore.dev>
References: <381355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381355/commits/1329dc05c5356b4a1da330852e31b7fb495d71e8
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix
new file mode 100644
index 000000000000..dda376e6846a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/fstat";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.mainProgram = "fstat";
+  meta.platforms = lib.platforms.freebsd;
+}
