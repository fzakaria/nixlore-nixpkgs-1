From: "MQ" <mq@4mq.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdp-toolkit: init at 3.6-unstable-2023-07-30
Date: Sat, 03 Feb 2024 21:50:49 +0000
Message-ID: <286158.patch.02ec1964c34e@nixpkgs.nixlore.dev>
In-Reply-To: <286158@nixpkgs.nixlore.dev>
References: <286158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286158/commits/02ec1964c34e65440e8a9d48e62b02553e0c8c9a
X-GitHub-Login: MQ37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/mdp-toolkit/default.nix    | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdp-toolkit/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3cfdea617d19..97f6c9c4b841 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12818,6 +12818,12 @@
     githubId = 2072185;
     name = "Marc Scholten";
   };
+  mq37 = {
+    email = "me@kopecky.io";
+    github = "MQ37";
+    githubId = 29043708;
+    name = "Jakub Kopecky";
+  };
   mrcjkb = {
     email = "marc@jakobi.dev";
     matrix = "@mrcjk:matrix.org";
diff --git a/pkgs/development/python-modules/mdp-toolkit/default.nix b/pkgs/development/python-modules/mdp-toolkit/default.nix
new file mode 100644
index 000000000000..f82558517c98
--- /dev/null
+++ b/pkgs/development/python-modules/mdp-toolkit/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, future
+, joblib
+, numpy
+, pytest
+, pythonOlder
+, scikit-learn
+}:
+
+buildPythonPackage rec {
+  pname = "mdp-toolkit";
+  version = "3.6-unstable-2023-07-30";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "mdp-toolkit";
+    repo = "mdp-toolkit";
+    rev = "64f14eee8af55ecba32f884710d0e52ebbeb258b";
+    hash = "sha256-s6cPS6HM70tJUUAZMw6nhGyj64yNvQt+HilMENwdFHQ=";
+  };
+
+  postPatch = ''
+    # https://github.com/mdp-toolkit/mdp-toolkit/issues/92
+    substituteInPlace mdp/utils/routines.py \
+    --replace numx.typeDict numx.sctypeDict
+    substituteInPlace mdp/test/test_NormalizingRecursiveExpansionNode.py \
+    --replace py.test"" "pytest"
+    substituteInPlace mdp/test/test_RecursiveExpansionNode.py \
+    --replace py.test"" "pytest"
+  '';
+
+  propagatedBuildInputs = [
+    future
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    joblib
+    pytest
+    scikit-learn
+  ];
+
+  pythonImportsCheck = [
+    "mdp"
+    "bimdp"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pytest --seed 7710873 mdp
+    pytest --seed 7710873 bimdp
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Library for building complex data processing software by combining widely used machine learning algorithms";
+    homepage = "https://mdp-toolkit.github.io/";
+    changelog = "https://github.com/mdp-toolkit/mdp-toolkit/blob/64f14eee8af55ecba32f884710d0e52ebbeb258b/CHANGES";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mq37 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf900cac00db..c2b48d50b272 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6946,6 +6946,7 @@ self: super: with self; {
   mdutils = callPackage ../development/python-modules/mdutils { };
 
   mdp = callPackage ../development/python-modules/mdp { };
+  mdp-toolkit = callPackage ../development/python-modules/mdp-toolkit { };
 
   measurement = callPackage ../development/python-modules/measurement { };
 
