From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sdjson: init at 0.5.0
Date: Sun, 09 Feb 2025 00:16:56 +0000
Message-ID: <380497.patch.7bf55a1a383a@nixpkgs.nixlore.dev>
In-Reply-To: <380497@nixpkgs.nixlore.dev>
References: <380497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380497/commits/7bf55a1a383ab2db1497bee8f932e335831dfe99
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sdjson/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/sdjson/default.nix

diff --git a/pkgs/development/python-modules/sdjson/default.nix b/pkgs/development/python-modules/sdjson/default.nix
new file mode 100644
index 000000000000..9df8b10dc5c1
--- /dev/null
+++ b/pkgs/development/python-modules/sdjson/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  domdf-python-tools,
+  fetchFromGitHub,
+  lib,
+  typing-extensions,
+  whey,
+}:
+
+buildPythonPackage rec {
+  pname = "sdjson";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "singledispatch-json";
+    tag = "v${version}";
+    hash = "sha256-7qwmPhij2X2GLtjeaoMCoOyT0qzYt9oFccWrQOq6LXw=";
+  };
+
+  build-system = [ whey ];
+
+  dependencies = [
+    domdf-python-tools
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "sdjson" ];
+
+  # missing dependency coincidence
+  doCheck = false;
+
+  meta = {
+    description = "Custom JSON Encoder for Python utilising functools.singledispatch";
+    homepage = "https://github.com/domdfcoding/singledispatch-json";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f7554dd90ff..0ce682680942 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14711,6 +14711,8 @@ self: super: with self; {
 
   sdds = callPackage ../development/python-modules/sdds { };
 
+  sdjson = callPackage ../development/python-modules/sdjson { };
+
   sdkmanager = callPackage ../development/python-modules/sdkmanager { };
 
   sdnotify = callPackage ../development/python-modules/sdnotify { };
