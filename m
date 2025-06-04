From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.inwx-domrobot: init at 3.2.0
Date: Wed, 04 Jun 2025 13:44:54 +0000
Message-ID: <413912.patch.9fe4bfe5c772@nixpkgs.nixlore.dev>
In-Reply-To: <413912@nixpkgs.nixlore.dev>
References: <413912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413912/commits/9fe4bfe5c77224b50b910568982f8d105ca797b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 021f5eafd81525ce52182091d710e233c30989d8)
---
 .../python-modules/inwx-domrobot/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/inwx-domrobot/default.nix

diff --git a/pkgs/development/python-modules/inwx-domrobot/default.nix b/pkgs/development/python-modules/inwx-domrobot/default.nix
new file mode 100644
index 000000000000..965a402ecd15
--- /dev/null
+++ b/pkgs/development/python-modules/inwx-domrobot/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "inwx-domrobot";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inwx";
+    repo = "python-client";
+    tag = "v${version}";
+    hash = "sha256-Nbs3xroJD61NbpaiTdjA3VFxzXIlnqmB1d7SJDj8VN8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "INWX" ];
+
+  meta = {
+    description = "INWX Domrobot Python Client";
+    homepage = "https://github.com/inwx/python-client";
+    changelog = "https://github.com/inwx/python-client/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff243b8e3553..17e5b711c8c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6845,6 +6845,8 @@ self: super: with self; {
 
   invoke = callPackage ../development/python-modules/invoke { };
 
+  inwx-domrobot = callPackage ../development/python-modules/inwx-domrobot { };
+
   iocapture = callPackage ../development/python-modules/iocapture { };
 
   iocextract = callPackage ../development/python-modules/iocextract { };
