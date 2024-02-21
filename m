From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.caldav: init at 0.2.1
Date: Wed, 21 Feb 2024 11:39:49 +0000
Message-ID: <290412.patch.24b33978e728@nixpkgs.nixlore.dev>
In-Reply-To: <290412@nixpkgs.nixlore.dev>
References: <290412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290412/commits/24b33978e72807a71792bb3e65813541d878a178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/caldav/default.nix          | 59 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/caldav/default.nix

diff --git a/pkgs/development/ocaml-modules/caldav/default.nix b/pkgs/development/ocaml-modules/caldav/default.nix
new file mode 100644
index 000000000000..be8a479528b9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/caldav/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildDunePackage
+, fetchurl
+, cohttp
+, cohttp-lwt
+, dispatch
+, hex
+, icalendar
+, lwt
+, metrics
+, mirage-clock
+, mirage-crypto-rng
+, mirage-kv
+, mirage-random
+, ppx_deriving
+, ptime
+, sexplib
+, tyxml
+, xmlm
+}:
+
+buildDunePackage rec {
+  pname = "caldav";
+  version = "0.2.1";
+
+  minimalOCamlVersion = "4.08.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/robur-coop/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "5cc85adbf892ea676e67a2451d12cabd930fba45f534bced7e7b00e2d282ddba";
+  };
+
+  propagatedBuildInputs = [
+    cohttp
+    cohttp-lwt
+    dispatch
+    hex
+    icalendar
+    lwt
+    metrics
+    mirage-clock
+    mirage-crypto-rng
+    mirage-kv
+    mirage-random
+    ppx_deriving
+    ptime
+    sexplib
+    tyxml
+    xmlm
+  ];
+
+  meta = {
+    description = "A CalDAV server";
+    homepage = "https://github.com/robur-coop/caldav";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 278b697d0b34..d4e4bdaabb69 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -127,6 +127,8 @@ let
       inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices;
     };
 
+    caldav = callPackage ../development/ocaml-modules/caldav { };
+
     calendar = callPackage ../development/ocaml-modules/calendar { };
 
     callipyge = callPackage ../development/ocaml-modules/callipyge { };
