From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.textual-slider: 0.1.2
Date: Thu, 09 May 2024 10:45:03 +0000
Message-ID: <310308.patch.ab817e8094e9@nixpkgs.nixlore.dev>
In-Reply-To: <310308@nixpkgs.nixlore.dev>
References: <310308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310308/commits/ab817e8094e933c4d217db2ba7fa1328fa7abdc4
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-slider/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-slider/default.nix

diff --git a/pkgs/development/python-modules/textual-slider/default.nix b/pkgs/development/python-modules/textual-slider/default.nix
new file mode 100644
index 000000000000..b3fface6ea58
--- /dev/null
+++ b/pkgs/development/python-modules/textual-slider/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, textual
+}:
+
+buildPythonPackage rec {
+  pname = "textual-slider";
+  version = "0.1.2";
+
+  disabled = pythonOlder "3.7";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-u2ODMEVZT4SYgHDKJfTh0vOJC04S3OZCWvK0WvJVWDg=";
+  };
+
+  nativeBuildInputs = [
+  ];
+
+  propagatedBuildInputs = [
+    textual
+  ];
+
+  pythonImportsCheck = [ "textual_slider" ];
+
+  meta = with lib; {
+    description = "A Textual widget for a simple slider.";
+    homepage = "https://github.com/TomJGooding/textual-slider";
+    changelog = "https://github.com/TomJGooding/textual-slider/blob/main/CHANGELOG.md";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jloyet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fdff34afa70..80caa84303f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15012,6 +15012,8 @@ self: super: with self; {
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
+  textual-slider = callPackage ../development/python-modules/textual-slider { };
+
   textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
 
   testbook = callPackage ../development/python-modules/testbook { };
