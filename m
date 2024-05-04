From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] pythonPackages.pynpm: init at 0.2.0
Date: Sat, 04 May 2024 16:54:35 +0000
Message-ID: <309071.patch.8cc9761616f9@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/8cc9761616f9690a07d3d5981f08ff1b8f604569
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynpm/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynpm/default.nix

diff --git a/pkgs/development/python-modules/pynpm/default.nix b/pkgs/development/python-modules/pynpm/default.nix
new file mode 100644
index 000000000000..33697f5fb722
--- /dev/null
+++ b/pkgs/development/python-modules/pynpm/default.nix
@@ -0,0 +1,29 @@
+{ lib, python3, fetchFromGitHub, }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pynpm";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inveniosoftware";
+    repo = "pynpm";
+    rev = "v${version}";
+    hash = "sha256-GjfylyxPZrRGCLuNZejmTdQGz5JugKHYpVix8WF/8QI=";
+  };
+
+  nativeBuildInputs =
+    [ python3.pkgs.babel python3.pkgs.setuptools python3.pkgs.wheel ];
+
+  pythonImportsCheck = [ "pynpm" ];
+
+  meta = with lib; {
+    description = "Python interface to your NPM and package.json";
+    homepage = "https://github.com/inveniosoftware/pynpm";
+    changelog =
+      "https://github.com/inveniosoftware/pynpm/blob/${src.rev}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "pynpm";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739e2c577792..2832c39dd64b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9953,6 +9953,8 @@ self: super: with self; {
 
   pynotifier = callPackage ../development/python-modules/pynotifier { };
 
+  pynpm = callPackage ../development/python-modules/pynpm { };
+
   pynuki = callPackage ../development/python-modules/pynuki { };
 
   pynut2 = callPackage ../development/python-modules/pynut2 { };
