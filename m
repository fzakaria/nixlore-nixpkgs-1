From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fullmoon: init at 1.0.2
Date: Wed, 09 Apr 2025 21:19:56 +0000
Message-ID: <397494.patch.d5218e5eb2b0@nixpkgs.nixlore.dev>
In-Reply-To: <397494@nixpkgs.nixlore.dev>
References: <397494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397494/commits/d5218e5eb2b0727c750353d94ac9270c943eae6a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fullmoon/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/fullmoon/default.nix

diff --git a/pkgs/development/python-modules/fullmoon/default.nix b/pkgs/development/python-modules/fullmoon/default.nix
new file mode 100644
index 000000000000..f474b226ff07
--- /dev/null
+++ b/pkgs/development/python-modules/fullmoon/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage {
+  pname = "fullmoon";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jr-k";
+    repo = "python-fullmoon";
+    rev = "702b94d9924cce8c156a3d7951bea65b19022358";
+    hash = "sha256-d0OL5z2DCOp0xSYBAdaMHZV9wmZJ6jiQTl7NZjMYJRA=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preCheck
+    python example.py
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Determine the occurrence of the next full moon or to determine if a given date is/was/will be a full moon";
+    homepage = "https://github.com/jr-k/python-fullmoon";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 323b48f55023..9d9afe789e4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5528,6 +5528,8 @@ self: super: with self; {
 
   fugashi = callPackage ../development/python-modules/fugashi { };
 
+  fullmoon = callPackage ../development/python-modules/fullmoon { };
+
   func-timeout = callPackage ../development/python-modules/func-timeout { };
 
   funcparserlib = callPackage ../development/python-modules/funcparserlib { };
