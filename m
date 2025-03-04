From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] h1: init at 1.0.0
Date: Tue, 04 Mar 2025 06:18:27 +0000
Message-ID: <386916.patch.990b27f3072b@nixpkgs.nixlore.dev>
In-Reply-To: <386916@nixpkgs.nixlore.dev>
References: <386916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386916/commits/990b27f3072b329367cc1879e37018ac154a8ecf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/h1/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/h1/default.nix

diff --git a/pkgs/development/ocaml-modules/h1/default.nix b/pkgs/development/ocaml-modules/h1/default.nix
new file mode 100644
index 000000000000..9bcd7776d827
--- /dev/null
+++ b/pkgs/development/ocaml-modules/h1/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  angstrom,
+  bigstringaf,
+  faraday,
+  httpun-types,
+  alcotest,
+  version ? "1.0.0",
+}:
+
+buildDunePackage {
+  inherit version;
+
+  pname = "h1";
+
+  src = fetchurl {
+    url = "https://github.com/robur-coop/ocaml-h1/releases/download/v${version}/h1-${version}.tbz";
+    hash = "sha256-uFHRcNmfHiFmdMAMKiS5KilIwMylf/AoJCfxllrIvRM=";
+  };
+
+  propagatedBuildInputs = [
+    angstrom
+    bigstringaf
+    faraday
+    httpun-types
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = {
+    description = "A high-performance, memory-efficient, and scalable web server for OCaml";
+    homepage = "https://github.com/robur-coop/ocaml-h1";
+    maintainers = [ lib.maintainers.vbgl ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 256ce961fa1b..cfcaaaf4e6ae 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -684,6 +684,8 @@ let
 
     ### H ###
 
+    h1 = callPackage ../development/ocaml-modules/h1 { };
+
     h2 = callPackage ../development/ocaml-modules/h2 { };
 
     h2-eio = callPackage ../development/ocaml-modules/h2/eio.nix { };
