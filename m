From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.icalendar: init at 0.1.7
Date: Wed, 21 Feb 2024 11:39:48 +0000
Message-ID: <290412.patch.e326099474c7@nixpkgs.nixlore.dev>
In-Reply-To: <290412@nixpkgs.nixlore.dev>
References: <290412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290412/commits/e326099474c75426d6cef6dd77c572412d8aaa9f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/icalendar/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/icalendar/default.nix

diff --git a/pkgs/development/ocaml-modules/icalendar/default.nix b/pkgs/development/ocaml-modules/icalendar/default.nix
new file mode 100644
index 000000000000..35cdd616a45a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/icalendar/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildDunePackage
+, fetchurl
+, fmt
+, gmap
+, ppx_deriving
+, ptime
+, re
+, uri
+}:
+
+buildDunePackage rec {
+  pname = "icalendar";
+  version = "0.1.7";
+
+  minimalOCamlVersion = "4.08.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/robur-coop/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "4f88b5b211fb8e84c54ead56a2c50a134987e23b9cff418dcd289a6cfc1c25f5";
+  };
+
+  propagatedBuildInputs = [ fmt gmap ppx_deriving ptime re uri ];
+
+  meta = {
+    description =
+      "A library to parse and print the iCalendar (RFC 5545) format";
+    homepage = "https://github.com/robur-coop/icalendar";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5e59435d789b..278b697d0b34 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -667,6 +667,8 @@ let
 
     ### I ###
 
+    icalendar = callPackage ../development/ocaml-modules/icalendar { };
+
     imagelib = callPackage ../development/ocaml-modules/imagelib { };
 
     index = callPackage ../development/ocaml-modules/index { mtime = mtime_1; };
