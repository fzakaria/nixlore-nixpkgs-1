From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pythonPackages.pynpm: init at 0.2.0
Date: Wed, 03 Jan 2024 12:12:14 +0000
Message-ID: <278472.patch.deae82e26beb@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/deae82e26beb564e1abc20cd6ad5ce0d10cc8269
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
index ad629d03a366..b41a7f6039bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9817,6 +9817,8 @@ self: super: with self; {
 
   pynose = callPackage ../development/python-modules/pynose { };
 
+  pynpm = callPackage ../development/python-modules/pynpm { };
+
   pynuki = callPackage ../development/python-modules/pynuki { };
 
   pynut2 = callPackage ../development/python-modules/pynut2 { };
