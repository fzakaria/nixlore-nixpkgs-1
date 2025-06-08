From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.cbor: init at 0.5
Date: Sun, 08 Jun 2025 10:02:14 +0000
Message-ID: <414967.patch.96723827998e@nixpkgs.nixlore.dev>
In-Reply-To: <414967@nixpkgs.nixlore.dev>
References: <414967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414967/commits/96723827998e4653c5439d03c4ec1e5dfcbcebf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7baddbc4fdabc865e2c875b36614269e107c10ea)
---
 .../ocaml-modules/cbor/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cbor/default.nix

diff --git a/pkgs/development/ocaml-modules/cbor/default.nix b/pkgs/development/ocaml-modules/cbor/default.nix
new file mode 100644
index 000000000000..09287676de68
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cbor/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  ocplib-endian,
+  yojson,
+}:
+
+buildDunePackage rec {
+  pname = "cbor";
+  version = "0.5";
+
+  minimalOCamlVersion = "4.07.0";
+
+  src = fetchurl {
+    url = "https://github.com/ygrek/ocaml-cbor/releases/download/${version}/ocaml-cbor-${version}.tar.gz";
+    hash = "sha256-4mpm/fv9X5uFRQO8XqBhOpxYwZreEtJ3exIwN6YulKM=";
+  };
+
+  propagatedBuildInputs = [
+    ocplib-endian
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    yojson
+  ];
+
+  meta = {
+    description = "CBOR encoder/decoder (RFC 7049) - native OCaml implementation";
+    homepage = "https://github.com/ygrek/ocaml-cbor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ infinidoge ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 087745078bc6..d300bcd8249a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -202,6 +202,8 @@ let
           git-binary = pkgs.git;
         };
 
+        cbor = callPackage ../development/ocaml-modules/cbor { };
+
         cfstream = callPackage ../development/ocaml-modules/cfstream { };
 
         chacha = callPackage ../development/ocaml-modules/chacha { };
