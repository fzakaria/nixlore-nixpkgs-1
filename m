From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.odds: init at 1.2
Date: Wed, 25 Dec 2024 20:23:15 +0000
Message-ID: <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
In-Reply-To: <368180@nixpkgs.nixlore.dev>
References: <368180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368180/commits/be157625b60a2b98adf893a4dfb3d560d201b0e9
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/odds/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/odds/default.nix

diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
new file mode 100644
index 000000000000..2c2d58978090
--- /dev/null
+++ b/pkgs/development/ocaml-modules/odds/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  menhir,
+  cmdliner,
+}:
+buildDunePackage rec {
+  pname = "odds";
+  version = "1.2";
+
+  minimalOcamlVersion = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "raphael-proust";
+    repo = pname;
+    tag = version;
+    hash = "sha256-tPDowkpsJQKCoeuXOb9zPORoudUvkRBZ3OzkH2QE2zg=";
+  };
+
+  propagatedBuildInputs = [
+    cmdliner
+  ];
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  meta = {
+    description = "Dice roller";
+    homepage = "https://github.com/raphael-proust/odds";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.Denommus ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1eb7e48874fd..b9e08714dce3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1408,6 +1408,8 @@ let
 
     odate = callPackage ../development/ocaml-modules/odate { };
 
+    odds = callPackage ../development/ocaml-modules/odds { };
+
     odig = callPackage ../development/ocaml-modules/odig { };
 
     odoc = callPackage ../development/ocaml-modules/odoc { };
