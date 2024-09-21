From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.textual-slider: init at 0.1.2
Date: Sat, 21 Sep 2024 21:39:21 +0000
Message-ID: <343585.patch.c645046b6a48@nixpkgs.nixlore.dev>
In-Reply-To: <343585@nixpkgs.nixlore.dev>
References: <343585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343585/commits/c645046b6a480aedade8f066ffd9bb93c087f233
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-slider/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-slider/default.nix

diff --git a/pkgs/development/python-modules/textual-slider/default.nix b/pkgs/development/python-modules/textual-slider/default.nix
new file mode 100644
index 000000000000..1a6734a31462
--- /dev/null
+++ b/pkgs/development/python-modules/textual-slider/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  textual,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-slider";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "TomJGooding";
+    repo = "textual-slider";
+    rev = "91e64bafe3aa72f8d875e76b437d6af9320e039e";
+    hash = "sha256-lwN7igiEB8uC9e7qBSVLuKCpF41+Ni7ZJ3cVK19cEY8=";
+  };
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [ textual ];
+
+  meta = with lib; {
+    description = "Textual widget for a simple slider";
+    homepage = "https://github.com/TomJGooding/textual-slider";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.lukegb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9231aecd6e8..dc4a98c30ab6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15411,6 +15411,8 @@ self: super: with self; {
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
+  textual-slider = callPackage ../development/python-modules/textual-slider { };
+
   textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
 
   testbook = callPackage ../development/python-modules/testbook { };
