From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] openbsd.slaac{d,ctl}: init
Date: Tue, 07 Jan 2025 06:32:37 +0000
Message-ID: <371699.patch.49f416fc6355@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/49f416fc6355221fd9de0777e8eb7b4b7c17a546
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix |  7 +++++++
 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix   | 15 +++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
new file mode 100644
index 000000000000..89f7d8c3328d
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
@@ -0,0 +1,7 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.sbin/slaacctl";
+
+  extraPaths = [ "sbin/slaacd" ];
+
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
new file mode 100644
index 000000000000..aa74b40de9e2
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation,
+  libevent,
+  byacc,
+}:
+mkDerivation {
+  path = "sbin/slaacd";
+
+  postPatch = ''
+    sed -i 's/DPADD/#DPADD/' $BSDSRCDIR/sbin/slaacd/Makefile
+  '';
+
+  buildInputs = [ libevent ];
+  extraNativeBuildInputs = [ byacc ];
+}
