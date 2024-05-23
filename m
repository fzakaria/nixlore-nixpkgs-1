From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.colorgram-py: init at 1.2.0
Date: Thu, 23 May 2024 07:10:59 +0000
Message-ID: <313895.patch.11ac1127423d@nixpkgs.nixlore.dev>
In-Reply-To: <313895@nixpkgs.nixlore.dev>
References: <313895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313895/commits/11ac1127423dc7b38f9757813bfa40b1fae832a2
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colorgram-py/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/colorgram-py/default.nix

diff --git a/pkgs/development/python-modules/colorgram-py/default.nix b/pkgs/development/python-modules/colorgram-py/default.nix
new file mode 100644
index 000000000000..e1f80af8038e
--- /dev/null
+++ b/pkgs/development/python-modules/colorgram-py/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "colorgram-py";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "obskyr";
+    repo = "colorgram.py";
+    rev = "v${version}";
+    hash = "sha256-jF/J6mOklKn+xE38zvFyrPs3WxwRPHGPHXd61b4SkIc=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = [ python3.pkgs.pillow ];
+
+  meta = with lib; {
+    description = "A Python module for extracting colors from images. Get a palette of any picture";
+    homepage = "https://github.com/obskyr/colorgram.py";
+    license = licenses.mit;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "colorgram-py";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 150965f1d205..c36921da991d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2372,6 +2372,8 @@ self: super: with self; {
 
   colorful = callPackage ../development/python-modules/colorful { };
 
+  colorgram-py = callPackage ../development/python-modules/colorgram-py { };
+
   colorlog = callPackage ../development/python-modules/colorlog { };
 
   colorlover = callPackage ../development/python-modules/colorlover { };
