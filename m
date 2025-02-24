From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.mirage-ptime: init at 5.0.0
Date: Mon, 24 Feb 2025 06:16:43 +0000
Message-ID: <384688.patch.21c2509a9186@nixpkgs.nixlore.dev>
In-Reply-To: <384688@nixpkgs.nixlore.dev>
References: <384688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384688/commits/21c2509a9186425b60460fd9f602ee93eb75f35e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-ptime/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-ptime/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-ptime/default.nix b/pkgs/development/ocaml-modules/mirage-ptime/default.nix
new file mode 100644
index 000000000000..af68dd9ad5a0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-ptime/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  ptime,
+  version ? "5.0.0",
+}:
+
+buildDunePackage {
+  inherit version;
+
+  pname = "mirage-ptime";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-ptime/releases/download/v${version}/mirage-ptime-${version}.tbz";
+    hash = "sha256-1VNWBGjVuU2yWwVzjCSZ8pDuZrFKwitDAuZn8fpENHE=";
+  };
+
+  propagatedBuildInputs = [ ptime ];
+
+  meta = {
+    description = "A POSIX clock for MirageOS";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+    changelog = "https://raw.githubusercontent.com/mirage/mirage-ptime/refs/tags/v${version}/CHANGES.md";
+    homepage = "https://github.com/mirage/mirage-ptime";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7bebc3af9364..35d5ba77ceaf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1216,6 +1216,8 @@ let
 
     mirage-protocols = callPackage ../development/ocaml-modules/mirage-protocols { };
 
+    mirage-ptime = callPackage ../development/ocaml-modules/mirage-ptime { };
+
     mirage-random = callPackage ../development/ocaml-modules/mirage-random { };
 
     mirage-random-test = callPackage ../development/ocaml-modules/mirage-random-test { };
