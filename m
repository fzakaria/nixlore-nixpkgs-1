From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.precisely: init at 0.1.9
Date: Mon, 16 Dec 2024 20:13:09 +0000
Message-ID: <365681.patch.a78b932d8a0a@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681/commits/a78b932d8a0a87dd70544c7847574a97d0383a4c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/precisely/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/precisely/default.nix

diff --git a/pkgs/development/python-modules/precisely/default.nix b/pkgs/development/python-modules/precisely/default.nix
new file mode 100644
index 000000000000..76300d76ff67
--- /dev/null
+++ b/pkgs/development/python-modules/precisely/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "precisely";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mwilliamson";
+    repo = "python-precisely";
+    tag = version;
+    hash = "sha256-jvvRreSGpRgDk1bbqC8Z/UEfvxwKilfc/sm7nxdJU6k=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "precisely" ];
+
+  # Tests are outdated and based on Nose, which is not supported anymore.
+  doCheck = false;
+
+  passthru.updateScripts = gitUpdater { };
+
+  meta = {
+    description = "Matcher library for Python";
+    homepage = "https://github.com/mwilliamson/python-precisely";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..2301eb0d2cb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10404,6 +10404,8 @@ self: super: with self; {
 
   ppk2-api = callPackage ../development/python-modules/ppk2-api { };
 
+  precisely = callPackage ../development/python-modules/precisely { };
+
   primp = callPackage ../development/python-modules/primp {
     inherit (pkgs.darwin.apple_sdk.frameworks) SystemConfiguration;
   };
