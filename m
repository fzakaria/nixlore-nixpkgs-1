From: "gjhenrique" <me@gjhenrique.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.onelogin-aws-assume-role: init at 1.10.1
Date: Fri, 11 Apr 2025 14:00:26 +0000
Message-ID: <397946.patch.cddab19521e2@nixpkgs.nixlore.dev>
In-Reply-To: <397946@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946/commits/cddab19521e2d71507798ce074f29825e13e6b8d
X-GitHub-Login: gjhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onelogin-aws-assume-role/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/onelogin-aws-assume-role/default.nix

diff --git a/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix b/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix
new file mode 100644
index 000000000000..c4af63223152
--- /dev/null
+++ b/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix
@@ -0,0 +1,42 @@
+{
+  boto3,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  lxml,
+  onelogin_2,
+  pyyaml,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "onelogin-aws-assume-role";
+  version = "1.10.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "onelogin";
+    repo = "onelogin-python-aws-assume-role";
+    rev = "v${version}";
+    hash = "sha256-cHaelV6Mkgpv5XaJFRzqJLWfdZ9ctG7GPAMkGnvIpT0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    boto3
+    lxml
+    onelogin_2
+    pyyaml
+  ];
+
+  meta = with lib; {
+    description = "Assume an AWS Role and get temporary credentials using OneLogin";
+    homepage = "https://github.com/onelogin/onelogin-python-aws-assume-role";
+    changelog = "https://github.com/onelogin/onelogin-python-aws-assume-role/tag/${src.rev}";
+    maintainers = with maintainers; [ gjhenrique ];
+    mainProgram = "onelogin-aws-assume-role";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ee0974762e9..b9cbf48cffc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10149,6 +10149,8 @@ self: super: with self; {
 
   onelogin_2 = callPackage ../development/python-modules/onelogin/2.nix { };
 
+  onelogin-aws-assume-role = callPackage ../development/python-modules/onelogin-aws-assume-role { };
+
   onetimepad = callPackage ../development/python-modules/onetimepad { };
 
   onetimepass = callPackage ../development/python-modules/onetimepass { };
