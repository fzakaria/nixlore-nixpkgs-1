From: "Alberto Fanton" <alberto.fanton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Sun, 06 Oct 2024 18:41:08 +0000
Message-ID: <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
In-Reply-To: <346917@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917/commits/a592354e4a3e79cd6eb1208464bffe9a81ca9a49
X-GitHub-Login: albertodvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi-hcloud/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulumi-hcloud/default.nix

diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
new file mode 100644
index 000000000000..315bc20c8873
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-hcloud/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  parver,
+  pulumi,
+  pythonOlder,
+  semver,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pulumi-hcloud";
+  version = "1.20.4";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-hcloud";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-m9MRXDTSC0K1raoH9gKPuxdwvUEnZ/ulp32xlY1Hsdo=";
+  };
+
+  sourceRoot = "${src.name}/sdk/python";
+
+  # The upstream repository does not contain tests
+  doCheck = false;
+
+  dependencies = [
+    parver
+    pulumi
+    semver
+  ];
+
+  pythonImportsCheck = [ "pulumi_hcloud" ];
+
+  meta = with lib; {
+    description = "Pulumi python hetzner web services provider";
+    homepage = "https://github.com/pulumi/pulumi-hcloud";
+    changelog = "https://github.com/pulumi/pulumi-hcloud/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ albertodvp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ad8f58a3be3..4b226cf865db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1412,6 +1412,8 @@ self: super: with self; {
 
   pulumi-command = pkgs.pulumiPackages.pulumi-command.sdks.python;
 
+  pulumi-hcloud = callPackage ../development/python-modules/pulumi-hcloud { };
+
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
   backcall = callPackage ../development/python-modules/backcall { };
