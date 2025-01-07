From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] openbsd.{dhcpleasectl,dhcpleased}: init
Date: Tue, 07 Jan 2025 06:32:36 +0000
Message-ID: <371699.patch.4042d960c3ff@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/4042d960c3ff318809ff91e5afb50a0e5ab99a0e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix |  7 +++++++
 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix  | 15 +++++++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix    |  7 +++++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
new file mode 100644
index 000000000000..dff762ab7580
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
@@ -0,0 +1,7 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.sbin/dhcpleasectl";
+
+  extraPaths = [ "sbin/dhcpleased" ];
+
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
new file mode 100644
index 000000000000..5431e89c6c2a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation,
+  libevent,
+  byacc,
+}:
+mkDerivation {
+  path = "sbin/dhcpleased";
+
+  postPatch = ''
+    sed -i 's/DPADD/#DPADD/' $BSDSRCDIR/sbin/dhcpleased/Makefile
+  '';
+
+  buildInputs = [ libevent ];
+  extraNativeBuildInputs = [ byacc ];
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
new file mode 100644
index 000000000000..9c98075f529c
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
@@ -0,0 +1,7 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "lib/libevent";
+  preInstall = ''
+    mkdir -p $out/include
+  '';
+}
