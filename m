From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] openbsd.top: init
Date: Tue, 07 Jan 2025 06:32:42 +0000
Message-ID: <371699.patch.f91116ab40ad@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/f91116ab40adc6827d058308a5cecc74d928d8c8
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix | 13 +++++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/top.nix       |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/top.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
new file mode 100644
index 000000000000..11185d75261a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkDerivation,
+  buildPackages,
+}:
+mkDerivation {
+  path = "lib/libcurses";
+
+  makeFlags = [
+    "AWK=${lib.getBin buildPackages.gawk}/bin/awk"
+    "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
+  ];
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/top.nix b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
new file mode 100644
index 000000000000..3cd374fd6161
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
@@ -0,0 +1,6 @@
+{ mkDerivation, libcurses }:
+mkDerivation {
+  path = "usr.bin/top";
+
+  buildInputs = [ libcurses ];
+}
