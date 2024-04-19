From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python311Packages.kiui: init 0.2.7
Date: Fri, 19 Apr 2024 15:06:11 +0000
Message-ID: <305326.patch.82e85866c0ae@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/82e85866c0ae32e169f43519491599b02fce832e
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kiui/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/kiui/default.nix

diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
new file mode 100644
index 000000000000..59270af9209c
--- /dev/null
+++ b/pkgs/development/python-modules/kiui/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  varname,
+  lazy-loader,
+  objprint,
+  setuptools,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "kiui";
+  version = "0.2.7";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ashawkey";
+    repo = "kiuikit";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk="; # SHA256 hash of the source
+  };
+
+  nativeBuildInputs = [
+    lazy-loader
+    varname
+    objprint
+    setuptools
+  ];
+  meta = with lib; {
+    homepage = "https://github.com/ashawkey/kiuikit";
+    description = "A maintained, reusable and trustworthy toolkit for 3D computer vision tasks.";
+    license = licenses.asl20;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd86bccca1f1..e36e0ad886d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6361,6 +6361,8 @@ self: super: with self; {
 
   kitchen = callPackage ../development/python-modules/kitchen { };
 
+  kiui = callPackage ../development/python-modules/kiui { };
+
   kivy = callPackage ../development/python-modules/kivy {
     inherit (pkgs) mesa;
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate ApplicationServices AVFoundation;
