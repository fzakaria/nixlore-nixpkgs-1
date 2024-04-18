From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.friendly-traceback: init at unstable-2022-11-28
Date: Thu, 18 Apr 2024 09:21:29 +0000
Message-ID: <305019.patch.d1c27680df91@nixpkgs.nixlore.dev>
In-Reply-To: <305019@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019/commits/d1c27680df91fa65130083a4ef37ae1001c2c54e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../friendly-traceback/default.nix            | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/friendly-traceback/default.nix

diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
new file mode 100644
index 000000000000..d4bb0aa3e6f3
--- /dev/null
+++ b/pkgs/development/python-modules/friendly-traceback/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, pytestCheckHook
+, asttokens
+, executing
+, pure-eval
+, six
+, stack-data
+}:
+
+buildPythonPackage rec {
+  pname = "friendly-traceback";
+  version = "unstable-2022-11-28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "friendly-traceback";
+    repo = "friendly-traceback";
+    rev = "ac62c2e661310342e25f7c78d12749df483d2dbf";
+    hash = "sha256-X4Z1mOQWjliW9SsyFcmLicoGEey6lQ/CwHnoxrZrj9Y=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  dependencies = [
+    asttokens
+    executing
+    pure-eval
+    six
+    stack-data
+  ];
+
+  pythonImportsCheck = [ "friendly_traceback" ];
+
+  meta = {
+    description = "Friendlier Python tracebacks";
+    homepage = "https://github.com/friendly-traceback/friendly-traceback/tree/main";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "friendly-traceback";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a78d1c956a7a..b5bf020b0c97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4508,6 +4508,8 @@ self: super: with self; {
 
   frida-python = callPackage ../development/python-modules/frida-python { };
 
+  friendly-traceback = callPackage ../development/python-modules/friendly-traceback { };
+
   frigidaire = callPackage ../development/python-modules/frigidaire { };
 
   frilouz = callPackage ../development/python-modules/frilouz { };
