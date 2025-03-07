From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.quart-schema: init at 0.21.0
Date: Fri, 07 Mar 2025 16:59:54 +0000
Message-ID: <387962.patch.573098527b58@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/573098527b5825536394acaaf090b93e48c95134
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quart-schema/default.nix   | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/quart-schema/default.nix

diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
new file mode 100644
index 000000000000..99885cb26b21
--- /dev/null
+++ b/pkgs/development/python-modules/quart-schema/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  pyhumps,
+  quart,
+  msgspec,
+  attrs,
+  pytestCheckHook,
+  pytest-asyncio,
+  pydantic,
+  hypothesis,
+}:
+
+buildPythonPackage rec {
+  pname = "quart-schema";
+  version = "0.21.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pgjones";
+    repo = "quart-schema";
+    tag = version;
+    hash = "sha256-FpjnhSTkjskCxT874ABrD3Zew4g4R977xaYvJhVTDxw=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    pyhumps
+    quart
+    msgspec
+    attrs
+  ];
+
+  pythonImportsCheck = [
+    "quart"
+    "quart_schema"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pydantic
+    hypothesis
+  ];
+
+  preCheck = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--no-cov-on-fail" ""
+  '';
+
+  meta = {
+    description = "Create subcommand-based CLI programs with docopt";
+    homepage = "https://github.com/abingham/docopt-subcommands";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68d64a0e3516..9cc830e269e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14031,6 +14031,8 @@ self: super: with self; {
 
   quart-cors = callPackage ../development/python-modules/quart-cors { };
 
+  quart-schema = callPackage ../development/python-modules/quart-schema { };
+
   quaternion = callPackage ../development/python-modules/quaternion { };
 
   qudida = callPackage ../development/python-modules/qudida { };
