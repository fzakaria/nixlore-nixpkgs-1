From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.slskd-api: init at 0.1.5
Date: Wed, 16 Apr 2025 01:11:35 +0000
Message-ID: <399031.patch.829372fd3958@nixpkgs.nixlore.dev>
In-Reply-To: <399031@nixpkgs.nixlore.dev>
References: <399031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399031/commits/829372fd3958a66905c71ff7482417c3efd28631
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slskd-api/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/slskd-api/default.nix

diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
new file mode 100644
index 000000000000..84393f97a475
--- /dev/null
+++ b/pkgs/development/python-modules/slskd-api/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools-git-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "slskd-api";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bigoulours";
+    repo = "slskd-python-api";
+    tag = "v${version}";
+    hash = "sha256-Kyzbd8y92VFzjIp9xVbhkK9rHA/6KCCJh7kNS/MtixI=";
+  };
+
+  nativeBuildInputs = [ setuptools-git-versioning ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "slskd_api" ];
+
+  meta = {
+    description = "API Wrapper to interact with slskd";
+    homepage = "https://slskd-api.readthedocs.io/";
+    changelog = "https://github.com/bigoulours/slskd-python-api/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ getchoo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfb5f4b148d4..b183d14bf78a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15912,6 +15912,8 @@ self: super: with self; {
 
   slpp = callPackage ../development/python-modules/slpp { };
 
+  slskd-api = callPackage ../development/python-modules/slskd-api { };
+
   slugid = callPackage ../development/python-modules/slugid { };
 
   sly = callPackage ../development/python-modules/sly { };
