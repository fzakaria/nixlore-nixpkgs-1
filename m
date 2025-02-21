From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freebsd.{jls,jexec}: init
Date: Fri, 21 Feb 2025 19:21:45 +0000
Message-ID: <384017.patch.480101e0506e@nixpkgs.nixlore.dev>
In-Reply-To: <384017@nixpkgs.nixlore.dev>
References: <384017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384017/commits/480101e0506e947a171e034fe5ff709db3602f68
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix | 13 +++++++++++++
 pkgs/os-specific/bsd/freebsd/pkgs/jls.nix   | 15 +++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/jls.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix b/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
new file mode 100644
index 000000000000..76317cc71bb9
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkDerivation,
+  libjail,
+}:
+mkDerivation {
+  path = "usr.sbin/jexec";
+  buildInputs = [
+    libjail
+  ];
+  meta.mainProgram = "jexec";
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix b/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix
new file mode 100644
index 000000000000..6f2378142ea2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkDerivation,
+  libjail,
+  libxo,
+}:
+mkDerivation {
+  path = "usr.sbin/jls";
+  buildInputs = [
+    libjail
+    libxo
+  ];
+  meta.mainProgram = "jls";
+  meta.platforms = lib.platforms.freebsd;
+}
