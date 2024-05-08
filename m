From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-autoshare: init at 1.0.0b6
Date: Wed, 08 May 2024 12:28:18 +0000
Message-ID: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
In-Reply-To: <310093@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093/commits/2ac5ea7729f433c9b698381c2bafe251dd9c7631
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moduon MT-1075
---
 pkgs/by-name/gi/git-autoshare/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-autoshare/package.nix

diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
new file mode 100644
index 000000000000..a685f182ef9b
--- /dev/null
+++ b/pkgs/by-name/gi/git-autoshare/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  git,
+  lib,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "git-autoshare";
+  version = "1.0.0b6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "acsone";
+    repo = "git-autoshare";
+    rev = version;
+    hash = "sha256-F8wcAayIR6MH8e0cQSwFJn/AVSLG3tVil80APjcFG/0=";
+  };
+
+  build-system = with python3Packages; [ setuptools-scm ];
+  dependencies = with python3Packages; [
+    appdirs
+    click
+    pyyaml
+  ];
+
+  # Tests require network
+  doCheck = false;
+
+  makeWrapperArgs = [ "--set-default GIT_AUTOSHARE_GIT_BIN ${lib.getExe git}" ];
+
+  pythonImportsCheck = [ "git_autoshare" ];
+
+  meta = {
+    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
+    description = "Git clone wrapper that automatically uses --reference to save disk space and download time";
+    homepage = "https://github.com/acsone/git-autoshare";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
