From: "Cameron Dart" <8763518+SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bulk-downloader-for-reddit: init at 2.6.2
Date: Wed, 29 May 2024 21:24:17 +0000
Message-ID: <315727.patch.5a3d6799dc85@nixpkgs.nixlore.dev>
In-Reply-To: <315727@nixpkgs.nixlore.dev>
References: <315727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315727/commits/5a3d6799dc851ddb65f1abb1fbd8275d9b62ea47
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bu/bulk-downloader-for-reddit/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix

diff --git a/pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix b/pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix
new file mode 100644
index 000000000000..c2d7eba049a0
--- /dev/null
+++ b/pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "bulk-downloader-for-reddit";
+  version = "2.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aliparlakci";
+    repo = "bulk-downloader-for-reddit";
+    rev = "v${version}";
+    hash = "sha256-nmjULsp4xufbAEKlWjbXWTnmv1WfdLJJher2oyr+x0Y=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    appdirs
+    beautifulsoup4
+    click
+    dict2xml
+    praw
+    pyyaml
+    requests
+    yt-dlp
+  ];
+
+  passthru.optional-dependencies = with python3.pkgs; {
+    dev = [
+      black
+      flake8-pyproject
+      isort
+      pre-commit
+      pytest
+      tox
+    ];
+  };
+
+  pythonImportsCheck = [ "bdfr" ];
+
+  meta = {
+    description = "Downloads and archives content from reddit";
+    homepage = "https://github.com/aliparlakci/bulk-downloader-for-reddit/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ skamdart ];
+    mainProgram = "bdfr";
+  };
+}
