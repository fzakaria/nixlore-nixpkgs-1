From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freebsd.libcam: init
Date: Wed, 05 Mar 2025 08:55:35 +0000
Message-ID: <387243.patch.bdd609bfd319@nixpkgs.nixlore.dev>
In-Reply-To: <387243@nixpkgs.nixlore.dev>
References: <387243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387243/commits/bdd609bfd319c01d518f1902eef74b9a30010334
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
new file mode 100644
index 000000000000..90341417d67f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  libsbuf,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libcam";
+  extraPaths = [
+    "sys/cam"
+  ];
+  buildInputs = [
+    libsbuf
+  ];
+  MK_TESTS = "no";
+  meta.platforms = lib.platforms.freebsd;
+}
