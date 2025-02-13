From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] xonsh.xontribs.xontrib-fish-completer: init at 0.0.1
Date: Thu, 13 Feb 2025 22:05:33 +0000
Message-ID: <381874.patch.cb78105719ea@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/cb78105719eabede7c07206e6c8ac8fca3539e88
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/xontribs/default.nix    |  1 +
 .../xontrib-fish-completer/default.nix        | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix

diff --git a/pkgs/by-name/xo/xonsh/xontribs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/default.nix
index 64e84a357fa8..4d06e9dd5039 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/default.nix
@@ -7,4 +7,5 @@
   xontrib-bashisms = callPackage ./xontrib-bashisms { };
   xontrib-debug-tools = callPackage ./xontrib-debug-tools { };
   xontrib-distributed = callPackage ./xontrib-distributed { };
+  xontrib-fish-completer = callPackage ./xontrib-fish-completer { };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
new file mode 100644
index 000000000000..71a9beacaf82
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  pytest-subprocess,
+  xonsh,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-fish-completer";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-fish-completer";
+    tag = version;
+    hash = "sha256-PhhdZ3iLPDEIG9uDeR5ctJ9zz2+YORHBhbsiLrJckyA=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"xonsh>=0.12.5"' ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    pytest-subprocess
+    xonsh
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Populate rich completions using fish and remove the default bash based completer";
+    homepage = "https://github.com/xonsh/xontrib-fish-completer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ greg ];
+  };
+}
