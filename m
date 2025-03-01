From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-of-theseus: init at unstable-2023-11-25
Date: Sat, 01 Mar 2025 18:54:39 +0000
Message-ID: <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
In-Reply-To: <386169@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169/commits/e41382f92d992a5b613350451e88beb248e94bce
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-of-theseus/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-of-theseus/package.nix

diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
new file mode 100644
index 000000000000..5e3ba5a834be
--- /dev/null
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication {
+  pname = "git-of-theseus";
+  version = "unstable-2023-11-25";
+
+  src = fetchFromGitHub {
+    owner = "erikbern";
+    repo = "git-of-theseus";
+    rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
+    hash = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+  dependencies = with python3Packages; [
+    gitpython
+    numpy
+    tqdm
+    wcmatch
+    pygments
+    matplotlib
+  ];
+
+  doCheck = false; # no tests
+  pythonImportsCheck = [ "git_of_theseus" ];
+
+  meta = {
+    description = "Analyze how a Git repo grows over time";
+    homepage = "https://github.com/erikbern/git-of-theseus";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "git-of-theseus-analyze";
+    maintainers = with lib.maintainers; [ ofalvai ];
+  };
+}
