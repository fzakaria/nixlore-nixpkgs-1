From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coqPackages.elm-extraction: init at 0.1.0
Date: Thu, 11 Jul 2024 12:46:45 +0000
Message-ID: <326305.patch.4b53e3a8f58b@nixpkgs.nixlore.dev>
In-Reply-To: <326305@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305/commits/4b53e3a8f58bd84a83a8b41c89c6e26b8fdebc86
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../coq-modules/elm-extraction/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/coq-modules/elm-extraction/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01211d6d7be8..68ca2a6f9c22 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -220,6 +220,12 @@
     github = "48cf";
     githubId = 32851089;
   };
+  _4ever2 = {
+    email = "eske@cs.au.dk";
+    github = "4ever2";
+    githubId = 3417013;
+    name = "Eske Nielsen";
+  };
   _6543 = {
     email = "6543@obermui.de";
     github = "6543";
diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
new file mode 100644
index 000000000000..9087d83b163a
--- /dev/null
+++ b/pkgs/development/coq-modules/elm-extraction/default.nix
@@ -0,0 +1,31 @@
+{ lib, mkCoqDerivation, which, coq
+  , metacoq, version ? null }:
+
+with lib; mkCoqDerivation {
+  pname = "elm-extraction";
+  repo = "coq-elm-extraction";
+  owner = "AU-COBRA";
+  domain = "github.com";
+
+  inherit version;
+  defaultVersion = with versions; switch [coq.coq-version metacoq.version] [
+    { cases = ["8.17" "1.3.1-8.17"]; out = "0.1.0"; }
+    { cases = ["8.18" "1.3.1-8.18"]; out = "0.1.0"; }
+    { cases = ["8.19" "1.3.1-8.19"]; out = "0.1.0"; }
+  ] null;
+
+  release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
+  release."0.1.0".rev = "v0.1.0";
+
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [ coq.ocamlPackages.findlib metacoq ];
+
+  patchPhase = ''patchShebangs ./tests/process-extraction-examples.sh'';
+
+  meta = {
+    description = "A framework for extracting Coq programs to Elm";
+    maintainers = with maintainers; [ _4ever2 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 5998f4234eb6..7e0312fe3db4 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -56,6 +56,7 @@ let
       corn = callPackage ../development/coq-modules/corn {};
       deriving = callPackage ../development/coq-modules/deriving {};
       dpdgraph = callPackage ../development/coq-modules/dpdgraph {};
+      elm-extraction = callPackage ../development/coq-modules/elm-extraction {};
       equations = callPackage ../development/coq-modules/equations { };
       extructures = callPackage ../development/coq-modules/extructures { };
       fiat_HEAD = callPackage ../development/coq-modules/fiat/HEAD.nix {};
