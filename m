From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change logical name
Date: Thu, 11 Jul 2024 12:46:47 +0000
Message-ID: <326305.patch.2a6802e59615@nixpkgs.nixlore.dev>
In-Reply-To: <326305@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305/commits/2a6802e5961592537a7a6c605041ddbe60910758
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/ElmExtraction/default.nix     | 52 +++++++++++++++++++
 .../coq-modules/elm-extraction/default.nix    | 52 -------------------
 pkgs/top-level/coq-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/coq-modules/ElmExtraction/default.nix
 delete mode 100644 pkgs/development/coq-modules/elm-extraction/default.nix

diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
new file mode 100644
index 000000000000..0a7a22c812a2
--- /dev/null
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  mkCoqDerivation,
+  which,
+  coq,
+  metacoq,
+  version ? null,
+}:
+
+with lib;
+mkCoqDerivation {
+  pname = "ElmExtraction";
+  repo = "coq-elm-extraction";
+  owner = "AU-COBRA";
+  domain = "github.com";
+
+  inherit version;
+  defaultVersion =
+    with versions;
+    switch
+      [
+        coq.coq-version
+        metacoq.version
+      ]
+      [
+        {
+          cases = [
+            (range "8.17" "8.20")
+            (range "1.3.1" "1.3.2")
+          ];
+          out = "0.1.0";
+        }
+      ]
+      null;
+
+  release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
+
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [
+    coq.ocamlPackages.findlib
+    metacoq
+  ];
+
+  postPatch = ''patchShebangs ./tests/process-extraction-examples.sh'';
+
+  meta = {
+    description = "A framework for extracting Coq programs to Elm";
+    maintainers = with maintainers; [ _4ever2 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
deleted file mode 100644
index 92c1bf512014..000000000000
--- a/pkgs/development/coq-modules/elm-extraction/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  which,
-  coq,
-  metacoq,
-  version ? null,
-}:
-
-with lib;
-mkCoqDerivation {
-  pname = "elm-extraction";
-  repo = "coq-elm-extraction";
-  owner = "AU-COBRA";
-  domain = "github.com";
-
-  inherit version;
-  defaultVersion =
-    with versions;
-    switch
-      [
-        coq.coq-version
-        metacoq.version
-      ]
-      [
-        {
-          cases = [
-            (range "8.17" "8.20")
-            (range "1.3.1" "1.3.2")
-          ];
-          out = "0.1.0";
-        }
-      ]
-      null;
-
-  release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
-
-  releaseRev = v: "v${v}";
-
-  propagatedBuildInputs = [
-    coq.ocamlPackages.findlib
-    metacoq
-  ];
-
-  postPatch = ''patchShebangs ./tests/process-extraction-examples.sh'';
-
-  meta = {
-    description = "A framework for extracting Coq programs to Elm";
-    maintainers = with maintainers; [ _4ever2 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 7e0312fe3db4..6b4d1059ca1b 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -56,7 +56,7 @@ let
       corn = callPackage ../development/coq-modules/corn {};
       deriving = callPackage ../development/coq-modules/deriving {};
       dpdgraph = callPackage ../development/coq-modules/dpdgraph {};
-      elm-extraction = callPackage ../development/coq-modules/elm-extraction {};
+      ElmExtraction = callPackage ../development/coq-modules/ElmExtraction {};
       equations = callPackage ../development/coq-modules/equations { };
       extructures = callPackage ../development/coq-modules/extructures { };
       fiat_HEAD = callPackage ../development/coq-modules/fiat/HEAD.nix {};
