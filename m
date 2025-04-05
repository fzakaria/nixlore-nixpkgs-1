From: "maningreen" <flibbers@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pros-cli: init at 3.5.5
Date: Sat, 05 Apr 2025 15:51:24 +0000
Message-ID: <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
In-Reply-To: <396371@nixpkgs.nixlore.dev>
References: <396371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396371/commits/48f96713ce61ae1c30017dd9a7dd2b5546f5da8d
X-GitHub-Login: gavinDunlap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  5 +++
 pkgs/by-name/pr/pros-cli/package.nix | 57 ++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pr/pros-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b18b0ce7c27b..fa4b4b919fd3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14611,6 +14611,11 @@
     githubId = 40720523;
     name = "MangoIV";
   };
+  maningreen = {
+    email = "flibbers@protonmail.com";
+    github = "maningreen";
+    githubId = "184766246";
+  };
   manipuladordedados = {
     email = "manipuladordedados@gmail.com";
     github = "manipuladordedados";
diff --git a/pkgs/by-name/pr/pros-cli/package.nix b/pkgs/by-name/pr/pros-cli/package.nix
new file mode 100644
index 000000000000..c2764690e390
--- /dev/null
+++ b/pkgs/by-name/pr/pros-cli/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  gcc-arm-embedded,
+  python3Packages,
+  lib,
+}:
+let
+  version = "3.5.5";
+in
+python3Packages.buildPythonApplication {
+
+  inherit version;
+  pname = "pros-cli";
+
+  src = fetchFromGitHub {
+    owner = "purduesigbots";
+    repo = "pros-cli";
+    tag = version;
+    hash = "sha256-Lw3NJaFmJFt0g3N+jgmGLG5AMeMB4Tqk3d4mPPWvC/c=";
+  };
+
+  dependencies = with python3Packages; [
+    setuptools
+    wheel
+    jsonpickle
+    pyserial
+    tabulate
+    cobs
+    click
+    rich-click
+    cachetools
+    requests-futures
+    semantic-version
+    colorama
+    pyzmq
+    sentry-sdk
+    pypng
+    pyinstaller
+    gcc-arm-embedded
+  ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://pros.cs.purdue.edu/v5/index.html";
+    downloadPage = "https://github.com/purduesigbots/pros-cli/releases/";
+    changelog = "https://github.com/purduesigbots/pros-cli/releases/tag/${version}";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.maningreen ];
+    description = "Purdue University's Command Line Interface for managing PROS projects";
+    longDescription = ''
+      Purdue University's Command Line Interface for managing PROS projects.
+      Works with V5 and the Cortex.
+    '';
+    mainProgram = "pros";
+  };
+}
