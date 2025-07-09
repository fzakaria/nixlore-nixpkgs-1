From: "Xelden" <anpiz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.slskd-api: init at 0.2.4
Date: Wed, 09 Jul 2025 08:23:16 +0000
Message-ID: <423722.patch.f9e2b48f8f2d@nixpkgs.nixlore.dev>
In-Reply-To: <423722@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722/commits/f9e2b48f8f2d4f128a625bd8e84414e9f7024f2b
X-GitHub-Login: Xelden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slskd-api/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/slskd-api/default.nix

diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
new file mode 100644
index 000000000000..830a2cddedd3
--- /dev/null
+++ b/pkgs/development/python-modules/slskd-api/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slskd-api";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bigoulours";
+    repo = "slskd-python-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rEfBT13NutwCfrWcxQf67rhtmxlB8Ws6RY8fObidSs8=";
+  };
+
+  # setuptools-git-versioning needs .git to find the version.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'setup_requires = ["setuptools-git-versioning"],' 'version = "${finalAttrs.version}",'
+    sed -i '/setuptools_git_versioning={/,/},/d' setup.py
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Tests need a running slskd instance and network access.
+  doCheck = false;
+
+  pythonImportsCheck = [ "slskd_api" ];
+
+  meta = {
+    description = "Python wrapper for the slskd API";
+    homepage = "https://github.com/bigoulours/slskd-python-api";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xelden ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96460cd2cf5a..985a0f932654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19463,6 +19463,8 @@ self: super: with self; {
 
   slpp = callPackage ../development/python-modules/slpp { };
 
+  slskd-api = callPackage ../development/python-modules/slskd-api { };
+
   sly = callPackage ../development/python-modules/sly { };
 
   smart-meter-texas = callPackage ../development/python-modules/smart-meter-texas { };
