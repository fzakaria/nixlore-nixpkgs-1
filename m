From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.cadwyn-core: init at 9.1.0
Date: Mon, 09 Nov 2026 22:47:51 +0000
Message-ID: <585749.patch.a9a22f5e1df6@nixpkgs.nixlore.dev>
In-Reply-To: <585749@nixpkgs.nixlore.dev>
References: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749/commits/a9a22f5e1df6e33e0e973091a5fb7a765b7b7009
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 .../python-modules/cadwyn-core/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/cadwyn-core/default.nix

diff --git a/pkgs/development/python-modules/cadwyn-core/default.nix b/pkgs/development/python-modules/cadwyn-core/default.nix
new file mode 100644
index 000000000000..22b1afcad7bf
--- /dev/null
+++ b/pkgs/development/python-modules/cadwyn-core/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pydantic,
+  typing-extensions,
+  typing-inspection,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cadwyn-core";
+  version = "9.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zmievsa";
+    repo = "cadwyn";
+    tag = finalAttrs.version;
+    hash = "sha256-DusxOHl/sNdmH6/bh5qYzKvGVzH4oNjing+8HR3G7kM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cadwyn-core";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pydantic
+    typing-extensions
+    typing-inspection
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # The tests assert that they import the installed package rather than the
+  # source tree, so run them from outside the unpacked source.
+  preCheck = ''
+    cd "$NIX_BUILD_TOP"
+  '';
+  pytestFlags = [ "${finalAttrs.src.name}/cadwyn-core/tests" ];
+
+  pythonImportsCheck = [ "cadwyn_core" ];
+
+  meta = {
+    description = "Cadwyn's Stripe-like API versioning without FastAPI";
+    homepage = "https://github.com/zmievsa/cadwyn/tree/main/cadwyn-core";
+    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..05d469835153 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2892,6 +2892,8 @@ self: super: with self; {
 
   cadwyn = callPackage ../development/python-modules/cadwyn { };
 
+  cadwyn-core = callPackage ../development/python-modules/cadwyn-core { };
+
   caffe = toPythonModule (
     pkgs.caffe.override {
       pythonSupport = true;
