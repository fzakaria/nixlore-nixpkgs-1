From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] terraform-compliance: migrate to `by-name` overlay
Date: Sun, 28 Apr 2024 06:58:33 +0000
Message-ID: <307415.patch.2fda2e7ef747@nixpkgs.nixlore.dev>
In-Reply-To: <307415@nixpkgs.nixlore.dev>
References: <307415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307415/commits/2fda2e7ef747ccdee29a64ecb077d30b9a0ad686
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-compliance/default.nix  | 61 -------------------
 .../te/terraform-compliance/package.nix       | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/terraform-compliance/default.nix
 create mode 100644 pkgs/by-name/te/terraform-compliance/package.nix

diff --git a/pkgs/applications/networking/cluster/terraform-compliance/default.nix b/pkgs/applications/networking/cluster/terraform-compliance/default.nix
deleted file mode 100644
index f87cdff374f7..000000000000
--- a/pkgs/applications/networking/cluster/terraform-compliance/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "terraform-compliance";
-  version = "1.3.48";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "terraform-compliance";
-    repo = "cli";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-2nf/EJcC4KYTBItByX47UqTSs2EOgsUAgRbLEdB4Iyg=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "IPython==7.16.1" "IPython" \
-      --replace "diskcache==5.1.0" "diskcache>=5.1.0" \
-      --replace "radish-bdd==0.13.1" "radish-bdd" \
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    diskcache
-    emoji
-    filetype
-    gitpython
-    ipython
-    junit-xml
-    lxml
-    mock
-    netaddr
-    radish-bdd
-    semver
-    orjson
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    "test_which_success"
-    "test_readable_plan_file_is_not_json"
-  ];
-
-  pythonImportsCheck = [
-    "terraform_compliance"
-  ];
-
-  meta = with lib; {
-    description = "BDD test framework for terraform";
-    mainProgram = "terraform-compliance";
-    homepage = "https://github.com/terraform-compliance/cli";
-    changelog = "https://github.com/terraform-compliance/cli/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kalbasit kashw2 ];
-  };
-}
diff --git a/pkgs/by-name/te/terraform-compliance/package.nix b/pkgs/by-name/te/terraform-compliance/package.nix
new file mode 100644
index 000000000000..f87cdff374f7
--- /dev/null
+++ b/pkgs/by-name/te/terraform-compliance/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "terraform-compliance";
+  version = "1.3.48";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "terraform-compliance";
+    repo = "cli";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-2nf/EJcC4KYTBItByX47UqTSs2EOgsUAgRbLEdB4Iyg=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "IPython==7.16.1" "IPython" \
+      --replace "diskcache==5.1.0" "diskcache>=5.1.0" \
+      --replace "radish-bdd==0.13.1" "radish-bdd" \
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    diskcache
+    emoji
+    filetype
+    gitpython
+    ipython
+    junit-xml
+    lxml
+    mock
+    netaddr
+    radish-bdd
+    semver
+    orjson
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_which_success"
+    "test_readable_plan_file_is_not_json"
+  ];
+
+  pythonImportsCheck = [
+    "terraform_compliance"
+  ];
+
+  meta = with lib; {
+    description = "BDD test framework for terraform";
+    mainProgram = "terraform-compliance";
+    homepage = "https://github.com/terraform-compliance/cli";
+    changelog = "https://github.com/terraform-compliance/cli/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kalbasit kashw2 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 625cbfa488f7..cd3d34060e8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40334,8 +40334,6 @@ with pkgs;
 
   terraform-backend-git = callPackage ../applications/networking/cluster/terraform-backend-git { };
 
-  terraform-compliance = python3Packages.callPackage ../applications/networking/cluster/terraform-compliance { };
-
   terraform-docs = callPackage ../applications/networking/cluster/terraform-docs { };
 
   terraform-inventory = callPackage ../applications/networking/cluster/terraform-inventory { };
