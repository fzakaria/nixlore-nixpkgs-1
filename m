From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.busylight-for-humans: init at 0.32.0
Date: Sun, 28 Apr 2024 13:37:48 +0000
Message-ID: <307469.patch.78df97642439@nixpkgs.nixlore.dev>
In-Reply-To: <307469@nixpkgs.nixlore.dev>
References: <307469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307469/commits/78df97642439eba28b71ab7b3ed1ab061597a037
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitvector-for-humans/default.nix          | 41 ++++++++++++
 .../busylight-for-humans/default.nix          | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitvector-for-humans/default.nix
 create mode 100644 pkgs/development/python-modules/busylight-for-humans/default.nix

diff --git a/pkgs/development/python-modules/bitvector-for-humans/default.nix b/pkgs/development/python-modules/bitvector-for-humans/default.nix
new file mode 100644
index 000000000000..5652d850a7ea
--- /dev/null
+++ b/pkgs/development/python-modules/bitvector-for-humans/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  poetry-core,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "bitvector-for-humans";
+  version = "0.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JnyJny";
+    repo = "bitvector";
+    rev = version;
+    hash = "sha256-GVTRD83tq/Hea53US4drOD5ruoYCLTVd24aZOSdDsSo=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/JnyJny/bitvector/pull/1
+      name = "fix-poetry-core.patch";
+      url = "https://github.com/JnyJny/bitvector/commit/e5777f2425895ed854e54bed2ed9d993f6feaf2f.patch";
+      hash = "sha256-BG3IpDMys88RtkPOd58CWpRWKKzbNe5kV+64hWjtecE=";
+    })
+  ];
+
+  build-system = [ poetry-core ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "bitvector" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/JnyJny/bitvector";
+    description = "This simple bit vector implementation aims to make addressing single bits a little less fiddly.";
+    license = licenses.asl20;
+    maintainers = teams.helsinki-systems.members;
+  };
+}
diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
new file mode 100644
index 000000000000..6882416b57c8
--- /dev/null
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  poetry-core,
+  pytestCheckHook,
+  pytest-mock,
+  bitvector-for-humans,
+  hidapi,
+  loguru,
+  pyserial,
+  typer,
+  webcolors,
+}:
+buildPythonPackage rec {
+  pname = "busylight-for-humans";
+  version = "0.32.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JnyJny";
+    repo = "busylight";
+    rev = version;
+    hash = "sha256-rdgkTk9x3bO5H01Bo2yOGIIxkoLv1k7kkJidJu/1HDQ=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/JnyJny/busylight/pull/369
+      name = "fix-poetry-core.patch";
+      url = "https://github.com/helsinki-systems/busylight/commit/74ca283e2250564f422d904ece1b9ab0dd9a8f6c.patch";
+      hash = "sha256-eif9ycSYL8ZpXsvNCOHDJlpj12oauyzlMKUScZMzllc=";
+    })
+  ];
+
+  build-system = [ poetry-core ];
+  dependencies = [
+    bitvector-for-humans
+    hidapi
+    loguru
+    pyserial
+    typer
+    webcolors
+  ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  disabledTestPaths = [ "tests/test_pydantic_models.py" ];
+
+  pythonImportsCheck = [ "busylight" ];
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    $out/bin/busylight udev-rules -o $out/lib/udev/rules.d/99-busylight.rules
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/JnyJny/busylight";
+    description = "Control USB connected presence lights from multiple vendors via the command-line or web API.";
+    mainProgram = "busylight";
+    license = licenses.asl20;
+    maintainers = teams.helsinki-systems.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6b0da130ca3..c895c0da3615 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1614,6 +1614,8 @@ self: super: with self; {
 
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
+  bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
+
   bizkaibus = callPackage ../development/python-modules/bizkaibus { };
 
   bjoern = callPackage ../development/python-modules/bjoern { };
@@ -1869,6 +1871,8 @@ self: super: with self; {
 
   bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
 
+  busylight-for-humans = callPackage ../development/python-modules/busylight-for-humans { };
+
   busypie = callPackage ../development/python-modules/busypie { };
 
   bx-py-utils = callPackage ../development/python-modules/bx-py-utils { };
