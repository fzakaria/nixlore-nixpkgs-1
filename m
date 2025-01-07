From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] openbsd.{ktrace,kdump}: init
Date: Tue, 07 Jan 2025 06:32:45 +0000
Message-ID: <371699.patch.bffd9c03d1b4@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/bffd9c03d1b45551572b9438712ecfe6d68dc5a1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix  | 8 ++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix | 4 ++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
new file mode 100644
index 000000000000..6248db492ceb
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
@@ -0,0 +1,8 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/kdump";
+  extraPaths = [
+    "sys"
+    "usr.bin/ktrace"
+  ];
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
new file mode 100644
index 000000000000..88258006e262
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/ktrace";
+}
