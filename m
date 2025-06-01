From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.dbus: init at 4.1
Date: Sun, 01 Jun 2025 11:44:33 +0000
Message-ID: <412914.patch.9d13aa66306d@nixpkgs.nixlore.dev>
In-Reply-To: <412914@nixpkgs.nixlore.dev>
References: <412914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412914/commits/9d13aa66306ded7d97b05e8826eacc33457cc920
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/dbus/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/tcl-packages.nix               |  5 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/dbus/default.nix

diff --git a/pkgs/development/tcl-modules/dbus/default.nix b/pkgs/development/tcl-modules/dbus/default.nix
new file mode 100644
index 000000000000..a881931b1d6c
--- /dev/null
+++ b/pkgs/development/tcl-modules/dbus/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  pkg-config,
+  dbus,
+}:
+
+mkTclDerivation rec {
+  pname = "dbus";
+  version = "4.1";
+
+  src = fetchzip {
+    url = "https://chiselapp.com/user/schelte/repository/dbus/uv/dbus-${version}.tar.gz";
+    hash = "sha256-8VIw475Q9kRh6UV6FxWCXKLKasqM1z58ed0rMgzEX3I=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+  ];
+
+  meta = {
+    description = "DBus bindings for Tcl";
+    homepage = "https://chiselapp.com/user/schelte/repository/dbus/home";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/top-level/tcl-packages.nix b/pkgs/top-level/tcl-packages.nix
index 6be1844b4c36..53646d3d61ea 100644
--- a/pkgs/top-level/tcl-packages.nix
+++ b/pkgs/top-level/tcl-packages.nix
@@ -7,6 +7,7 @@ in
   newScope,
   tcl,
   tk,
+  pkgs,
 }:
 
 lib.makeScope newScope (
@@ -17,5 +18,9 @@ lib.makeScope newScope (
     critcl = self.callPackage ../development/tcl-modules/critcl {
       tcllib = self.tcllib.override { withCritcl = false; };
     };
+
+    dbus = self.callPackage ../development/tcl-modules/dbus {
+      inherit (pkgs) dbus;
+    };
   })
 )
