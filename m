From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.mficlient: init at 0.5.0
Date: Tue, 21 Jan 2025 03:12:28 +0000
Message-ID: <375426.patch.3d50eee8611a@nixpkgs.nixlore.dev>
In-Reply-To: <375426@nixpkgs.nixlore.dev>
References: <375426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375426/commits/3d50eee8611ac8e34d4be6fd5c7a31a67fbee186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mficlient/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/mficlient/default.nix

diff --git a/pkgs/development/python-modules/mficlient/default.nix b/pkgs/development/python-modules/mficlient/default.nix
new file mode 100644
index 000000000000..2ddc35b0cf4e
--- /dev/null
+++ b/pkgs/development/python-modules/mficlient/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "mficlient";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "uilibs";
+    repo = "mficlient";
+    tag = "v${version}";
+    hash = "sha256-gr9E+3qYD3usK2AAk+autfFQVPL3RDtjG7vvsmZui80=";
+  };
+
+  postPatch = ''
+    cat >> pyproject.toml << EOF
+    [build-system]
+    requires = ["poetry-core"]
+    build-backend = "poetry.core.masonry.api"
+    EOF
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "mficlient" ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/uilibs/mficlient/blob/${src.tag}/CHANGELOG.md";
+    description = "Remote control client for Ubiquiti's UVC NVR";
+    homepage = "https://github.com/uilibs/mficlient";
+    license = lib.licenses.mit;
+    mainProgram = "mfi";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7b19bb4e7c2..02d808a1e394 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8154,6 +8154,8 @@ self: super: with self; {
 
   mf2py = callPackage ../development/python-modules/mf2py { };
 
+  mficlient = callPackage ../development/python-modules/mficlient { };
+
   mhcflurry = callPackage ../development/python-modules/mhcflurry { };
 
   mhcgnomes = callPackage ../development/python-modules/mhcgnomes { };
