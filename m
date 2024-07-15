From: "mathis" <mathis.guilbaud@avisto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ansible-gendoc: init at 0.1.11
Date: Mon, 15 Jul 2024 12:38:13 +0000
Message-ID: <327352.patch.c8f8f51f493b@nixpkgs.nixlore.dev>
In-Reply-To: <327352@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352/commits/c8f8f51f493b699592f83534b4ff40d5f4c6cdbf
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-gendoc/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/ansible-gendoc/default.nix

diff --git a/pkgs/development/python-modules/ansible-gendoc/default.nix b/pkgs/development/python-modules/ansible-gendoc/default.nix
new file mode 100644
index 000000000000..52fdee25f5ed
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-gendoc/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, installShellFiles
+, importlib-metadata
+, jinja2
+, rich
+, pyaml
+, gitpython
+, typer
+, giturlparse
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-gendoc";
+  version = "0.1.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "tZj40TzmhPUPANCL48Jsmeyzv8PVFHtsSdKQPkS0b+k=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = [
+    importlib-metadata
+    jinja2
+    rich
+    pyaml
+    gitpython
+    typer
+    giturlparse
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --cmd ansible-gendoc \
+          --bash <($out/bin/ansible-gendoc --show-completion bash) \
+          --fish <($out/bin/ansible-gendoc --show-completion fish) \
+          --zsh <($out/bin/ansible-gendoc --show-completion zsh)
+  '';
+
+  meta = {
+    description = "Auto generate Ansible documentation";
+    mainProgram = "ansible-gendoc";
+    homepage = "https://github.com/claranet/ansible-gendoc";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ sailord vinetos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b95c5af336a3..05a9ee1e3f87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -607,6 +607,8 @@ self: super: with self; {
 
   ansible-core = callPackage ../development/python-modules/ansible/core.nix { };
 
+  ansible-gendoc = callPackage ../development/python-modules/ansible-gendoc { };
+
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
 
   ansible-navigator = callPackage ../development/python-modules/ansible-navigator { };
