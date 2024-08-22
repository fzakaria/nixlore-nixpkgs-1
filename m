From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] coqPackages.itree-io: init at 0.1.1
Date: Thu, 22 Aug 2024 13:36:01 +0000
Message-ID: <336544.patch.cee200edbe14@nixpkgs.nixlore.dev>
In-Reply-To: <336544@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544/commits/cee200edbe146bab1defb5fc8ea234c0796a3d40
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/itree-io/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/coq-modules/itree-io/default.nix

diff --git a/pkgs/development/coq-modules/itree-io/default.nix b/pkgs/development/coq-modules/itree-io/default.nix
new file mode 100644
index 000000000000..f708509fce7a
--- /dev/null
+++ b/pkgs/development/coq-modules/itree-io/default.nix
@@ -0,0 +1,24 @@
+{ lib, mkCoqDerivation, coq, ITree, simple-io, version ? null }:
+
+mkCoqDerivation {
+  pname = "itree-io";
+  repo = "coq-itree-io";
+  owner = "Lysxia";
+  inherit version;
+
+  defaultVersion = let inherit (lib.versions) range; in
+    lib.switch coq.coq-version [
+      { case = range "8.12" "8.19"; out = "0.1.1"; }
+    ] null;
+  release = {
+    "0.1.1".sha256  = "sha256-IFwIj8dxW4jm2gvuUJ8LKZFSJeljp0bsn8fezxY6t2o=";
+  };
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [ ITree simple-io ];
+
+  meta = {
+    description = "Interpret itree in the IO monad of simple-io.";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 47d3c815ccef..ef7c315cca46 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -79,6 +79,7 @@ let
       iris-named-props = callPackage ../development/coq-modules/iris-named-props {};
       itauto = callPackage ../development/coq-modules/itauto { };
       ITree = callPackage ../development/coq-modules/ITree { };
+      itree-io = callPackage ../development/coq-modules/itree-io { };
       LibHyps = callPackage ../development/coq-modules/LibHyps {};
       ltac2 = callPackage ../development/coq-modules/ltac2 {};
       math-classes = callPackage ../development/coq-modules/math-classes { };
