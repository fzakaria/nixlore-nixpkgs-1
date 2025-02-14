From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.jasmin-proofs: init at 2024.07.2
Date: Fri, 14 Feb 2025 14:19:21 +0000
Message-ID: <382064.patch.ab2c7b30fafd@nixpkgs.nixlore.dev>
In-Reply-To: <382064@nixpkgs.nixlore.dev>
References: <382064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382064/commits/ab2c7b30fafd28a9e909fc3f22ec952f691ebe4b
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/jasmin/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/coq-modules/jasmin/default.nix

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
new file mode 100644
index 000000000000..16a1a15eb9e1
--- /dev/null
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  mathcomp,
+  mathcomp-word,
+  version ? null,
+}:
+
+mkCoqDerivation {
+  pname = "jasmin";
+  owner = "jasmin-lang";
+
+  inherit version;
+  defaultVersion =
+    with lib.versions;
+    lib.switch [ coq.version mathcomp.version ] [
+      { cases = [ (range "8.18" "8.20") (range "2.2" "2.3") ];
+        out = "2024.07.2"; }
+    ] null;
+  releaseRev = v: "v${v}";
+
+  release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
+
+  propagatedBuildInputs = [
+    mathcomp-word
+  ];
+
+  makeFlags = [ "-C" "proofs" ];
+
+  meta = with lib; {
+    description = "Jasmin language & verified compiler";
+    homepage = "https://github.com/jasmin-lang/jasmin/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ proux01 vbgl ];
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 372c95eb3df4..185ecbe78436 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -87,6 +87,7 @@ let
       itauto = callPackage ../development/coq-modules/itauto { };
       ITree = callPackage ../development/coq-modules/ITree { };
       itree-io = callPackage ../development/coq-modules/itree-io { };
+      jasmin = callPackage ../development/coq-modules/jasmin {};
       json = callPackage ../development/coq-modules/json {};
       lemma-overloading = callPackage ../development/coq-modules/lemma-overloading {};
       LibHyps = callPackage ../development/coq-modules/LibHyps {};
