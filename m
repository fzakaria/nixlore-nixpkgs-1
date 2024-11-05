From: "Kek5chen" <kx@imkx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminaltables3: init at 4.0.0
Date: Tue, 05 Nov 2024 22:47:53 +0000
Message-ID: <353928.patch.0000a5db7fe4@nixpkgs.nixlore.dev>
In-Reply-To: <353928@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928/commits/0000a5db7fe4407131daf88e1485ad5476ab8bba
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminaltables3/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/terminaltables3/default.nix

diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
new file mode 100644
index 000000000000..a241159ac4b1
--- /dev/null
+++ b/pkgs/development/python-modules/terminaltables3/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  pythonOlder,
+  python312Packages,
+}:
+
+buildPythonPackage rec {
+  pname = "terminaltables3";
+  version = "4.0.0";
+  pyproject = true;
+  disabled = pythonOlder "3.8";
+
+  build-system = [
+    poetry-core
+  ];
+
+  src = fetchFromGitHub {
+    owner = "matthewdeanmartin";
+    repo = "terminaltables3";
+    rev = "f1c465b36eb9b91a984d8864b21376e7c37075b8"; # Untagged commit 4.0.0
+    hash = "sha256-UcEovh1Eb4QNPwLGDjCphPlJSSkOdhCJ2fK3tuSWOTc=";
+  };
+
+  pythonImportsCheck = [ "terminaltables3" ];
+
+  # Tests are broken upstream
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python312Packages.colorama
+    python312Packages.colorclass
+    python312Packages.termcolor
+  ];
+
+  meta = with lib; {
+    description = "Display simple tables in terminals";
+    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kekschen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7111bf884db..63d8313d1dc9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15608,6 +15608,8 @@ self: super: with self; {
 
   terminaltables = callPackage ../development/python-modules/terminaltables { };
 
+  terminaltables3 = callPackage ../development/python-modules/terminaltables3 { };
+
   terminaltexteffects = callPackage ../development/python-modules/terminaltexteffects { };
 
   termplotlib = callPackage ../development/python-modules/termplotlib { };
