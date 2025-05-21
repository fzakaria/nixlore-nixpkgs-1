From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tyre: init at 0.5
Date: Wed, 21 May 2025 22:25:28 +0000
Message-ID: <409565.patch.139ac7da8810@nixpkgs.nixlore.dev>
In-Reply-To: <409565@nixpkgs.nixlore.dev>
References: <409565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409565/commits/139ac7da881026ef678f0990bd86dee74e566112
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/tyre/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tyre/default.nix

diff --git a/pkgs/development/ocaml-modules/tyre/default.nix b/pkgs/development/ocaml-modules/tyre/default.nix
new file mode 100644
index 000000000000..d3699255840d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tyre/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  re,
+  result,
+  seq,
+  alcotest,
+}:
+
+buildDunePackage rec {
+  pname = "tyre";
+  version = "0.5";
+
+  minimalOCamlVersion = "4.03.0";
+
+  src = fetchurl {
+    url = "https://github.com/Drup/tyre/releases/download/${version}/${pname}-${version}.tbz";
+    hash = "sha256-eqB/racqpxu5hVlC4Os+4AfDOeYj4UXF3S/4Ckkem2k=";
+  };
+
+  propagatedBuildInputs = [
+    re
+    result
+    seq
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Typed Regular Expressions";
+    homepage = "https://github.com/Drup/tyre";
+    changelog = "https://github.com/Drup/tyre/blob/${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ infinidoge ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 27d54dfe05a4..e9bee00dcd49 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2076,6 +2076,8 @@ let
 
         type_id = callPackage ../development/ocaml-modules/type_id { };
 
+        tyre = callPackage ../development/ocaml-modules/tyre { };
+
         tyxml = callPackage ../development/ocaml-modules/tyxml { };
 
         tyxml-lwd = callPackage ../development/ocaml-modules/lwd/tyxml-lwd.nix { };
