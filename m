From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reason-react: init at 0.15.0
Date: Tue, 03 Dec 2024 16:27:43 +0000
Message-ID: <361483.patch.4f8eb8d6b372@nixpkgs.nixlore.dev>
In-Reply-To: <361483@nixpkgs.nixlore.dev>
References: <361483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361483/commits/4f8eb8d6b372addadd81c837afa027c6ff7fd15b
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/reason-react/default.nix    | 23 ++++++++++++++
 .../ocaml-modules/reason-react/ppx.nix        | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/reason-react/default.nix
 create mode 100644 pkgs/development/ocaml-modules/reason-react/ppx.nix

diff --git a/pkgs/development/ocaml-modules/reason-react/default.nix b/pkgs/development/ocaml-modules/reason-react/default.nix
new file mode 100644
index 000000000000..340b0c1c27b1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/reason-react/default.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  melange,
+  reason,
+  reason-react-ppx,
+}:
+
+buildDunePackage {
+  pname = "reason-react";
+  inherit (reason-react-ppx) version src;
+  nativeBuildInputs = [
+    reason
+    melange
+  ];
+  buildInputs = [
+    reason-react-ppx
+    melange
+  ];
+  doCheck = true;
+  meta = reason-react-ppx.meta // {
+    description = "Reason bindings for React.js";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
new file mode 100644
index 000000000000..16068a1e6358
--- /dev/null
+++ b/pkgs/development/ocaml-modules/reason-react/ppx.nix
@@ -0,0 +1,31 @@
+{
+  buildDunePackage,
+  fetchurl,
+  lib,
+  ppxlib,
+}:
+
+let
+  version = "0.15.0";
+in
+buildDunePackage {
+  pname = "reason-react-ppx";
+  inherit version;
+  minimalOCamlVersion = "4.14";
+  src = fetchurl {
+    url = "https://github.com/reasonml/reason-react/releases/download/${version}/reason-react-${version}.tbz";
+    hash = "sha256-+pPJo/b50vp4pAC/ygI1LHB5O0pDJ1xpcQZOdFP8Q80=";
+  };
+  buildInputs = [
+    ppxlib
+  ];
+  doCheck = false; # Needs to run in reason-react, see default.nix
+  meta = {
+    description = "React.js JSX PPX";
+    homepage = "https://github.com/reasonml/reason-react";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.vog
+    ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 35cb14aff535..85ef3bb1ce10 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1650,6 +1650,10 @@ let
 
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
 
+    reason-react = callPackage ../development/ocaml-modules/reason-react { };
+
+    reason-react-ppx = callPackage ../development/ocaml-modules/reason-react/ppx.nix { };
+
     rebez = callPackage ../development/ocaml-modules/rebez { };
 
     reperf = callPackage ../development/ocaml-modules/reperf { };
