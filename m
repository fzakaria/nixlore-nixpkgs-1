From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.clip-server: init at 0.8.3
Date: Tue, 04 Jun 2024 15:49:52 +0000
Message-ID: <317230.patch.605ccdd18d5a@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/605ccdd18d5a3bd66397afc17f2e4c129916bf34
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clip-server/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/clip-server/default.nix

diff --git a/pkgs/development/python-modules/clip-server/default.nix b/pkgs/development/python-modules/clip-server/default.nix
new file mode 100644
index 000000000000..3e2db6fbe73f
--- /dev/null
+++ b/pkgs/development/python-modules/clip-server/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  fetchPypi,
+  ftfy,
+  torch,
+  regex,
+  torchvision,
+  prometheus-client,
+  open-clip-torch,
+  jina,
+  docarray,
+  pillow-avif-plugin,
+}:
+buildPythonPackage rec {
+  pname = "clip-server";
+  version = "0.8.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JWz5OGpZ/e9gTjnAliccQz2aWOVmnRZbFzBNLe3NyQU=";
+  };
+
+  nativeBuildInputs = with python.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    ftfy
+    torch
+    regex
+    torchvision
+    docarray
+    prometheus-client
+    open-clip-torch
+    #pillow-avif-plugin
+    jina
+  ];
+
+  pythonImportsCheck = [ "clip_server" ];
+
+  meta = with lib; {
+    description = "Embed images and sentences into fixed-length vectors via CLIP";
+    homepage = "https://pypi.org/project/clip-server";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ oddlama onny ];
+    mainProgram = "clip-server";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a49ed81cfa7a..7ad508030309 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2204,6 +2204,8 @@ self: super: with self; {
 
   clip-anytorch = callPackage ../development/python-modules/clip-anytorch { };
 
+  clip-server = callPackage ../development/python-modules/clip-server { };
+
   clr-loader = callPackage ../development/python-modules/clr-loader { };
 
   cock = callPackage ../development/python-modules/cock { };
