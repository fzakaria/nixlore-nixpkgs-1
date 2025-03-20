From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Thu, 20 Mar 2025 15:18:52 +0000
Message-ID: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
In-Reply-To: <391587@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587/commits/789e4447e73804807e62f8947ec027c84c4b8482
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/gi/git-of-theseus/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-of-theseus/package.nix

diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
new file mode 100644
index 000000000000..ec618d66e864
--- /dev/null
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -0,0 +1,46 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+python3Packages.buildPythonApplication {
+  pname = "git-of-theseus";
+  version = "0-unstable-2023-11-25";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "erikbern";
+    repo = "git-of-theseus";
+    rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
+    hash = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    gitpython
+    matplotlib
+    numpy
+    progressbar2
+    pygments
+    scipy
+    tqdm
+    wcmatch
+  ];
+
+  pythonImportsCheck = [ "git_of_theseus" ];
+
+  # No version flag, no python tests
+  doCheck = false;
+
+  meta = {
+    description = "Analyze how a Git repo grows over time";
+    homepage = "https://github.com/erikbern/git-of-theseus";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fzakaria ];
+    mainProgram = "git-of-theseus-analyze";
+  };
+}
