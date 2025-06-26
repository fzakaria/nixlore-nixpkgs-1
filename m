From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.kanalizer: init at 0.1.1
Date: Thu, 26 Jun 2025 17:50:34 +0000
Message-ID: <420296.patch.fad46aabd67e@nixpkgs.nixlore.dev>
In-Reply-To: <420296@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296/commits/fad46aabd67ea3c906155b63c6c7eeadbdafb398
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kanalizer/default.nix      | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/kanalizer/default.nix

diff --git a/pkgs/development/python-modules/kanalizer/default.nix b/pkgs/development/python-modules/kanalizer/default.nix
new file mode 100644
index 000000000000..06965e2120ab
--- /dev/null
+++ b/pkgs/development/python-modules/kanalizer/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "kanalizer";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "VOICEVOX";
+    repo = "kanalizer";
+    tag = version;
+    hash = "sha256-6GxTVlc0Ec80LYQoGgLVRVoi05u6vwt5WGkd4UYX2Lg=";
+  };
+
+  sourceRoot = "${src.name}/infer";
+
+  model =
+    let
+      modelTag = "v5";
+    in
+    fetchurl {
+      url = "https://huggingface.co/VOICEVOX/kanalizer-model/resolve/${modelTag}/model/c2k.safetensors";
+      hash = "sha256-sKhunAsN9Uwz2O1+eFQN8fh09eq67cFotTtLHsWJBRM=";
+    };
+
+  prePatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+
+    ln -s "$model" crates/kanalizer-rs/models/model-c2k.safetensors
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-2vnld5ReLsjm0kRoRAXhm+d0yj7AjfEr83xXhuyPbOU=";
+  };
+
+  buildAndTestSubdir = "crates/kanalizer-py";
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "kanalizer" ];
+
+  meta = {
+    description = "Library that guesses the Japanese pronounciation of English words";
+    homepage = "https://github.com/VOICEVOX/kanalizer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # the model file
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 324afdf61bbe..f6ed3e7c313e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7555,6 +7555,8 @@ self: super: with self; {
 
   kalshi-python = callPackage ../development/python-modules/kalshi-python { };
 
+  kanalizer = callPackage ../development/python-modules/kanalizer { };
+
   kanidm = callPackage ../development/python-modules/kanidm { };
 
   kaptan = callPackage ../development/python-modules/kaptan { };
