From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.flatbencode: init at 0.2.1
Date: Fri, 16 May 2025 01:49:37 +0000
Message-ID: <407500.patch.a67041ba6482@nixpkgs.nixlore.dev>
In-Reply-To: <407500@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500/commits/a67041ba648246b0d316cd5f18a247d9ea0a16d4
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flatbencode/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/flatbencode/default.nix

diff --git a/pkgs/development/python-modules/flatbencode/default.nix b/pkgs/development/python-modules/flatbencode/default.nix
new file mode 100644
index 000000000000..c7511dd7e8aa
--- /dev/null
+++ b/pkgs/development/python-modules/flatbencode/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "flatbencode";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "acatton";
+    repo = "flatbencode";
+    tag = "v${version}";
+    hash = "sha256-1/4w41E8IKygJTBcQOexiDytV6BvVBwIjajKz2uCfu8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "flatbencode" ];
+
+  meta = {
+    description = "Fast, safe and non-recursive implementation of Bittorrent bencoding";
+    homepage = "https://github.com/acatton/flatbencode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4351fb705a59..e4c7027d52a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5131,6 +5131,8 @@ self: super: with self; {
 
   flask-wtf = callPackage ../development/python-modules/flask-wtf { };
 
+  flatbencode = callPackage ../development/python-modules/flatbencode { };
+
   flatbuffers = callPackage ../development/python-modules/flatbuffers { inherit (pkgs) flatbuffers; };
 
   flatdict = callPackage ../development/python-modules/flatdict { };
