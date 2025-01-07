From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] openbsd.{newsyslog,syslogd}: init
Date: Tue, 07 Jan 2025 06:32:41 +0000
Message-ID: <371699.patch.5586cef733aa@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/5586cef733aa27a3d390b2a73f4f58fbd3ca7e7b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix   | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
new file mode 100644
index 000000000000..177170edb8f8
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/newsyslog";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
new file mode 100644
index 000000000000..340b08adba33
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
@@ -0,0 +1,17 @@
+{
+  mkDerivation,
+  libressl,
+  libevent,
+}:
+mkDerivation {
+  path = "usr.sbin/syslogd";
+
+  buildInputs = [
+    libressl
+    libevent
+  ];
+
+  postPatch = ''
+    sed -i /DPADD/d $BSDSRCDIR/usr.sbin/syslogd/Makefile
+  '';
+}
