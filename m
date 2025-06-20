From: "Vai Srivastava" <vaisriv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastf1: init at 3.6.1
Date: Fri, 20 Jun 2025 02:26:41 +0000
Message-ID: <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
In-Reply-To: <418309@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309/commits/f04dd1871e5dfc91fe5becb75b292fe48b31a6ac
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/fastf1/default.nix         | 111 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastf1/default.nix

diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
new file mode 100644
index 000000000000..c8429560c3c6
--- /dev/null
+++ b/pkgs/development/python-modules/fastf1/default.nix
@@ -0,0 +1,111 @@
+{
+  # lib & utils
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  # build
+  hatchling,
+  hatch-vcs,
+
+  # deps
+  cryptography,
+  matplotlib,
+  numpy,
+  pandas,
+  platformdirs,
+  pydantic,
+  pyjwt,
+  python-dateutil,
+  rapidfuzz,
+  requests,
+  requests-cache,
+  scipy,
+  signalrcore,
+  timple,
+  websockets,
+
+  # test deps
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "fastf1";
+  version = "3.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theOehrly";
+    repo = "Fast-F1";
+    tag = "v${version}";
+    hash = "sha256-PdkSeRQATXHr1DVu3JzUkquyi4g0uMABxm/1cEfBsC4=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    cryptography
+    matplotlib
+    numpy
+    pandas
+    platformdirs
+    pydantic
+    pyjwt
+    python-dateutil
+    rapidfuzz
+    requests
+    requests-cache
+    scipy
+    signalrcore
+    timple
+    websockets
+  ];
+  pythonRelaxDeps = [ "websockets" ];
+
+  postPatch = ''
+    # xdoctest's tests call the F1 API
+    # pytest-mpl's tests render images differently in the nix sandbox than in the test reference
+    substituteInPlace pytest.ini \
+      --replace-fail "addopts =" "" \
+      --replace-fail "  --doctest-glob=\"*.rst\"" "" \
+      --replace-fail "  --xdoctest" "" \
+      --replace-fail "  --mpl-baseline-path=fastf1/tests/mpl-baseline" "" \
+      --replace-fail "  --mpl-results-path=mpl-results" "" \
+      --replace-fail "  --mpl" ""
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  disabledTestPaths = [
+    # nix sandbox renders images differently than the test reference
+    "fastf1/tests/test_example_plots.py"
+
+    # requires network access
+    "fastf1/tests/test_api.py"
+    "fastf1/tests/test_core.py"
+    "fastf1/tests/test_events.py"
+    "fastf1/tests/test_input_data_handling.py"
+    "fastf1/tests/test_plotting.py"
+    "fastf1/tests/test_livetiming.py"
+    "fastf1/tests/test_mvapi.py"
+    "fastf1/tests/test_laps.py"
+    "fastf1/tests/test_telemetry.py"
+  ];
+
+  pythonImportsCheck = [ "fastf1" ];
+
+  meta = {
+    changelog = "https://github.com/theOehrly/Fast-F1/releases/tag/${src.tag}";
+    description = "Python package for accessing and analyzing Formula 1 results, schedules, timing data and telemetry";
+    homepage = "https://github.com/theOehrly/Fast-F1";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vaisriv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6544b79e9ae9..8aa3a0e08367 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5397,6 +5397,8 @@ self: super: with self; {
 
   fastexcel = callPackage ../development/python-modules/fastexcel { };
 
+  fastf1 = callPackage ../development/python-modules/fastf1 { };
+
   fastgit = callPackage ../development/python-modules/fastgit { };
 
   fasthtml = callPackage ../development/python-modules/fasthtml { };
