From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] openbsd.{id,libkvm,pkill,su}: init
Date: Tue, 07 Jan 2025 06:32:38 +0000
Message-ID: <371699.patch.2e1652a44cbc@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/2e1652a44cbc5d864f90acd2d673b0e28ba9a184
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/id.nix     |  6 ++++++
 pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix |  6 ++++++
 pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix  | 15 +++++++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/su.nix     | 12 ++++++++++++
 4 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/id.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/su.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/id.nix b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
new file mode 100644
index 000000000000..97addccf8329
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/id";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
new file mode 100644
index 000000000000..3fe8a1b2fdd2
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libkvm";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
new file mode 100644
index 000000000000..b217de6a7b00
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation,
+  libkvm,
+}:
+mkDerivation {
+  path = "usr.bin/pkill";
+
+  buildInputs = [
+    libkvm
+  ];
+
+  postPatch = ''
+    sed -i /DPADD/d $BSDSRCDIR/usr.bin/pkill/Makefile
+  '';
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
new file mode 100644
index 000000000000..d25db35d3e51
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
@@ -0,0 +1,12 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/su";
+
+  postPatch = ''
+    sed -i /BINMODE/d $BSDSRCDIR/usr.bin/su/Makefile
+  '';
+
+  meta.mainProgram = "su";
+}
