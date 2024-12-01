From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.autotiktokenizer: init at 0.2.1
Date: Sun, 01 Dec 2024 02:05:27 +0000
Message-ID: <360643.patch.881504a99e6f@nixpkgs.nixlore.dev>
In-Reply-To: <360643@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643/commits/881504a99e6fea3a12daf14728eaf00a03ad4c56
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../autotiktokenizer/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/autotiktokenizer/default.nix

diff --git a/pkgs/development/python-modules/autotiktokenizer/default.nix b/pkgs/development/python-modules/autotiktokenizer/default.nix
new file mode 100644
index 000000000000..6724f3da91b8
--- /dev/null
+++ b/pkgs/development/python-modules/autotiktokenizer/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  tiktoken,
+  huggingface-hub,
+}:
+
+buildPythonPackage rec {
+  pname = "autotiktokenizer";
+  version = "0.2.1";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "bhavnicksm";
+    repo = "autotiktokenizer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-50rs0wp6nxzoZ/aFB9fW/LcFKSL+OHLTtSxmgqnfCuU=";
+  };
+
+  dependencies = [
+    tiktoken
+    huggingface-hub
+  ];
+
+  doCheck = false; # attempt to connect to hugging face
+
+  pythonImportsCheck = [ "autotiktokenizer" ];
+
+  meta = {
+    description = "Accelerate your HuggingFace tokenizers by converting them to TikToken format";
+    homepage = "https://github.com/bhavnicksm/autotiktokenizer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bcd65059a35..4f9ac032eba5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1058,6 +1058,8 @@ self: super: with self; {
 
   autoslot = callPackage ../development/python-modules/autoslot { };
 
+  autotiktokenizer = callPackage ../development/python-modules/autotiktokenizer { };
+
   avahi = toPythonModule (pkgs.avahi.override {
     inherit python;
     withPython = true;
