From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] ansible: Migrate to by-name
Date: Sat, 05 Apr 2025 08:30:07 +0000
Message-ID: <396255.patch.1da10f04c5f9@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/1da10f04c5f96b19b5034e8bed1e8ae4b5ca76d7
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-doctor/package.nix | 64 ++++++++++++++
 pkgs/by-name/an/ansible-later/package.nix  | 63 ++++++++++++++
 pkgs/by-name/an/ansible-lint/package.nix   | 99 ++++++++++++++++++++++
 pkgs/tools/admin/ansible/doctor.nix        | 64 --------------
 pkgs/tools/admin/ansible/later.nix         | 63 --------------
 pkgs/tools/admin/ansible/lint.nix          | 99 ----------------------
 pkgs/top-level/all-packages.nix            |  6 --
 7 files changed, 226 insertions(+), 232 deletions(-)
 create mode 100644 pkgs/by-name/an/ansible-doctor/package.nix
 create mode 100644 pkgs/by-name/an/ansible-later/package.nix
 create mode 100644 pkgs/by-name/an/ansible-lint/package.nix
 delete mode 100644 pkgs/tools/admin/ansible/doctor.nix
 delete mode 100644 pkgs/tools/admin/ansible/later.nix
 delete mode 100644 pkgs/tools/admin/ansible/lint.nix

diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
new file mode 100644
index 000000000000..7f73118ba3db
--- /dev/null
+++ b/pkgs/by-name/an/ansible-doctor/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ansible-doctor";
+  version = "2.0.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "thegeeklab";
+    repo = "ansible-doctor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-nZv1PdR0kGrke2AjcDWjDWBdsw64UpHYFNDFAe/UoJo=";
+  };
+
+  patches = [
+    # https://github.com/thegeeklab/ansible-doctor/pull/541
+    (fetchpatch {
+      name = "poetry-dynamic-versioning-pep517.patch";
+      url = "https://github.com/thegeeklab/ansible-doctor/commit/b77ba9dccaef4b386bd54b128136c948665eb61a.patch";
+      hash = "sha256-XfdTkRk9B857V5DQnxlbwxTb098YwHzKGzNQBTQzWCM=";
+    })
+  ];
+
+  pythonRelaxDeps = true;
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    anyconfig
+    appdirs
+    colorama
+    environs
+    jinja2
+    jsonschema
+    nested-lookup
+    pathspec
+    python-json-logger
+    ruamel-yaml
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "ansibledoctor"
+  ];
+
+  meta = with lib; {
+    description = "Annotation based documentation for your Ansible roles";
+    mainProgram = "ansible-doctor";
+    homepage = "https://github.com/thegeeklab/ansible-doctor";
+    changelog = "https://github.com/thegeeklab/ansible-doctor/releases/tag/v${version}";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ tboerger ];
+  };
+}
diff --git a/pkgs/by-name/an/ansible-later/package.nix b/pkgs/by-name/an/ansible-later/package.nix
new file mode 100644
index 000000000000..08012dacdccd
--- /dev/null
+++ b/pkgs/by-name/an/ansible-later/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ansible-later";
+  version = "4.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thegeeklab";
+    repo = "ansible-later";
+    tag = "v${version}";
+    hash = "sha256-4ZHCnLeG5gr0UtKQLU+6xnTxUbxnLcmDd51Psnaa42I=";
+  };
+
+  pythonRelaxDeps = [
+    "python-json-logger"
+    "yamllint"
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    pyyaml
+    ansible-core
+    ansible
+    anyconfig
+    appdirs
+    colorama
+    jsonschema
+    nested-lookup
+    pathspec
+    python-json-logger
+    toolz
+    unidiff
+    yamllint
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "ansiblelater" ];
+
+  meta = {
+    description = "Best practice scanner for Ansible roles and playbooks";
+    homepage = "https://github.com/thegeeklab/ansible-later";
+    changelog = "https://github.com/thegeeklab/ansible-later/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tboerger ];
+    mainProgram = "ansible-later";
+  };
+}
diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
new file mode 100644
index 000000000000..aacb554af567
--- /dev/null
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  ansible,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ansible-lint";
+  version = "24.12.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ansible_lint";
+    hash = "sha256-9jYwnE5/ck/BpUTfUpxMI1T1TPNe3hHXUDZq+xFYpGQ=";
+  };
+
+  postPatch = ''
+    # it is fine if lint tools are missing
+    substituteInPlace conftest.py \
+      --replace "sys.exit(1)" ""
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "ruamel.yaml"
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
+    ansible-core
+    ansible-compat
+    black
+    filelock
+    importlib-metadata
+    jsonschema
+    packaging
+    pyyaml
+    rich
+    ruamel-yaml
+    subprocess-tee
+    wcmatch
+    yamllint
+  ];
+
+  # tests can't be easily run without installing things from ansible-galaxy
+  doCheck = false;
+
+  nativeCheckInputs = with python3.pkgs; [
+    flaky
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # ansible wants to write to $HOME and crashes if it can't
+    export HOME=$(mktemp -d)
+    export PATH=$PATH:${lib.makeBinPath [ ansible ]}
+
+    # create a working ansible-lint executable
+    export PATH=$PATH:$PWD/src/ansiblelint
+    ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
+    patchShebangs src/ansiblelint/__main__.py
+
+    # create symlink like in the git repo so test_included_tasks does not fail
+    ln -s ../roles examples/playbooks/roles
+  '';
+
+  disabledTests = [
+    # requires network
+    "test_cli_auto_detect"
+    "test_install_collection"
+    "test_prerun_reqs_v1"
+    "test_prerun_reqs_v2"
+    "test_require_collection_wrong_version"
+    # re-execs ansible-lint which does not works correct
+    "test_custom_kinds"
+    "test_run_inside_role_dir"
+    "test_run_multiple_role_path_no_trailing_slash"
+    "test_runner_exclude_globs"
+    "test_discover_lintables_umlaut"
+  ];
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
+
+  meta = with lib; {
+    description = "Best practices checker for Ansible";
+    mainProgram = "ansible-lint";
+    homepage = "https://github.com/ansible/ansible-lint";
+    changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sengaya ];
+  };
+}
diff --git a/pkgs/tools/admin/ansible/doctor.nix b/pkgs/tools/admin/ansible/doctor.nix
deleted file mode 100644
index 7f73118ba3db..000000000000
--- a/pkgs/tools/admin/ansible/doctor.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "ansible-doctor";
-  version = "2.0.4";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "thegeeklab";
-    repo = "ansible-doctor";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-nZv1PdR0kGrke2AjcDWjDWBdsw64UpHYFNDFAe/UoJo=";
-  };
-
-  patches = [
-    # https://github.com/thegeeklab/ansible-doctor/pull/541
-    (fetchpatch {
-      name = "poetry-dynamic-versioning-pep517.patch";
-      url = "https://github.com/thegeeklab/ansible-doctor/commit/b77ba9dccaef4b386bd54b128136c948665eb61a.patch";
-      hash = "sha256-XfdTkRk9B857V5DQnxlbwxTb098YwHzKGzNQBTQzWCM=";
-    })
-  ];
-
-  pythonRelaxDeps = true;
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    anyconfig
-    appdirs
-    colorama
-    environs
-    jinja2
-    jsonschema
-    nested-lookup
-    pathspec
-    python-json-logger
-    ruamel-yaml
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "ansibledoctor"
-  ];
-
-  meta = with lib; {
-    description = "Annotation based documentation for your Ansible roles";
-    mainProgram = "ansible-doctor";
-    homepage = "https://github.com/thegeeklab/ansible-doctor";
-    changelog = "https://github.com/thegeeklab/ansible-doctor/releases/tag/v${version}";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ tboerger ];
-  };
-}
diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
deleted file mode 100644
index 08012dacdccd..000000000000
--- a/pkgs/tools/admin/ansible/later.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  writableTmpDirAsHomeHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "ansible-later";
-  version = "4.0.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "thegeeklab";
-    repo = "ansible-later";
-    tag = "v${version}";
-    hash = "sha256-4ZHCnLeG5gr0UtKQLU+6xnTxUbxnLcmDd51Psnaa42I=";
-  };
-
-  pythonRelaxDeps = [
-    "python-json-logger"
-    "yamllint"
-  ];
-
-  build-system = with python3Packages; [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
-
-  dependencies = with python3Packages; [
-    pyyaml
-    ansible-core
-    ansible
-    anyconfig
-    appdirs
-    colorama
-    jsonschema
-    nested-lookup
-    pathspec
-    python-json-logger
-    toolz
-    unidiff
-    yamllint
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytest-cov-stub
-    pytest-mock
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  pythonImportsCheck = [ "ansiblelater" ];
-
-  meta = {
-    description = "Best practice scanner for Ansible roles and playbooks";
-    homepage = "https://github.com/thegeeklab/ansible-later";
-    changelog = "https://github.com/thegeeklab/ansible-later/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tboerger ];
-    mainProgram = "ansible-later";
-  };
-}
diff --git a/pkgs/tools/admin/ansible/lint.nix b/pkgs/tools/admin/ansible/lint.nix
deleted file mode 100644
index aacb554af567..000000000000
--- a/pkgs/tools/admin/ansible/lint.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-  ansible,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "ansible-lint";
-  version = "24.12.2";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "ansible_lint";
-    hash = "sha256-9jYwnE5/ck/BpUTfUpxMI1T1TPNe3hHXUDZq+xFYpGQ=";
-  };
-
-  postPatch = ''
-    # it is fine if lint tools are missing
-    substituteInPlace conftest.py \
-      --replace "sys.exit(1)" ""
-  '';
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRelaxDeps = [
-    "ruamel.yaml"
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
-    ansible-core
-    ansible-compat
-    black
-    filelock
-    importlib-metadata
-    jsonschema
-    packaging
-    pyyaml
-    rich
-    ruamel-yaml
-    subprocess-tee
-    wcmatch
-    yamllint
-  ];
-
-  # tests can't be easily run without installing things from ansible-galaxy
-  doCheck = false;
-
-  nativeCheckInputs = with python3.pkgs; [
-    flaky
-    pytest-xdist
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    # ansible wants to write to $HOME and crashes if it can't
-    export HOME=$(mktemp -d)
-    export PATH=$PATH:${lib.makeBinPath [ ansible ]}
-
-    # create a working ansible-lint executable
-    export PATH=$PATH:$PWD/src/ansiblelint
-    ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
-    patchShebangs src/ansiblelint/__main__.py
-
-    # create symlink like in the git repo so test_included_tasks does not fail
-    ln -s ../roles examples/playbooks/roles
-  '';
-
-  disabledTests = [
-    # requires network
-    "test_cli_auto_detect"
-    "test_install_collection"
-    "test_prerun_reqs_v1"
-    "test_prerun_reqs_v2"
-    "test_require_collection_wrong_version"
-    # re-execs ansible-lint which does not works correct
-    "test_custom_kinds"
-    "test_run_inside_role_dir"
-    "test_run_multiple_role_path_no_trailing_slash"
-    "test_runner_exclude_globs"
-    "test_discover_lintables_umlaut"
-  ];
-
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
-
-  meta = with lib; {
-    description = "Best practices checker for Ansible";
-    mainProgram = "ansible-lint";
-    homepage = "https://github.com/ansible/ansible-lint";
-    changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sengaya ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ab5698e8162..a6ce8fbf67f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7916,8 +7916,6 @@ with pkgs;
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
-  ansible-doctor = callPackage ../tools/admin/ansible/doctor.nix { };
-
   yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
@@ -7930,10 +7928,6 @@ with pkgs;
 
   inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
 
-  ansible-later = callPackage ../tools/admin/ansible/later.nix { };
-
-  ansible-lint = callPackage ../tools/admin/ansible/lint.nix { };
-
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
   antlr3_4 = callPackage ../development/tools/parsing/antlr/3.4.nix { };
   antlr3_5 = callPackage ../development/tools/parsing/antlr/3.5.nix { };
