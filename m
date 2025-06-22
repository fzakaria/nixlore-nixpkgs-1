From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add: deepseek-engineer 2025-06-22-9aa7a2d
Date: Sun, 22 Jun 2025 16:47:43 +0000
Message-ID: <419042.patch.f8f3c69f5562@nixpkgs.nixlore.dev>
In-Reply-To: <419042@nixpkgs.nixlore.dev>
References: <419042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419042/commits/f8f3c69f556200cc5b391a898f5cf2e1cd82adde
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to fork: https://github.com/Doriandarko/deepseek-engineer/pull/16
---
 pkgs/by-name/de/deepseek-engineer/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/de/deepseek-engineer/package.nix

diff --git a/pkgs/by-name/de/deepseek-engineer/package.nix b/pkgs/by-name/de/deepseek-engineer/package.nix
new file mode 100644
index 000000000000..80d27c4c1958
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-engineer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "deepseek-engineer";
+  version = "2025-06-22-9aa7a2d";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "tennox"; # FORK for: https://github.com/Doriandarko/deepseek-engineer/pull/16
+    repo = "deepseek-engineer";
+    rev = "d6f1d50a54203a69c0ffb77346c310c70bb7c393";
+    hash = "sha256-11tLCMo4DHOOCG9Y+JruQgdDDo7TQVJxaPuBTzl9g5I=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    openai
+    prompt-toolkit
+    pydantic
+    python-dotenv
+    rich
+  ];
+
+  postInstall = ''
+    cp $src/deepseek-eng.py $out/lib/python${python3Packages.python.pythonVersion}/site-packages/
+  '';
+
+  meta = with lib; {
+    description = "AI-powered software engineering assistant using DeepSeek";
+    homepage = "https://github.com/Doriandarko/deepseek-engineer";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ tennox ];
+    platforms = platforms.all;
+  };
+}
