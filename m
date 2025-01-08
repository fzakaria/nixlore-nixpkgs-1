From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocaml-systemd: init at 1.3
Date: Wed, 08 Jan 2025 05:51:26 +0000
Message-ID: <372037.patch.a28461436923@nixpkgs.nixlore.dev>
In-Reply-To: <372037@nixpkgs.nixlore.dev>
References: <372037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372037/commits/a2846143692374dc6128ce0c75274dcf7acb8bbe
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squash
---
 .../ocaml-modules/systemd/default.nix         | 19 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/systemd/default.nix

diff --git a/pkgs/development/ocaml-modules/systemd/default.nix b/pkgs/development/ocaml-modules/systemd/default.nix
new file mode 100644
index 000000000000..7046f1b9429e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/systemd/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildDunePackage, fetchFromGitHub, systemdLibs, }:
+buildDunePackage {
+  pname = "systemd";
+  version = "1.3";
+  src = fetchFromGitHub {
+    owner = "juergenhoetzel";
+    repo = "ocaml-systemd";
+    rev = "1.3";
+    hash = "sha256-/FV+mFhuB3mEZv34XZrA4gO6+QIYssXqurnvkNBTJ2o=";
+  };
+  minimalOCamlVersion = "4.06";
+  propagatedBuildInputs = [ systemdLibs ];
+  meta = {
+    platform = lib.platforms.linux;
+    description = "OCaml module for native access to the systemd facilities";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.atagen ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 093a0638c8c7..2105704520f8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1819,6 +1819,8 @@ let
 
     syslog-message = callPackage ../development/ocaml-modules/syslog-message { };
 
+    systemd = callPackage ../development/ocaml-modules/systemd { };
+
     ### T ###
 
     taglib = callPackage ../development/ocaml-modules/taglib {
