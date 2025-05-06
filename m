From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/59] python3Packages.mne: use pytest-cov-stub
Date: Tue, 06 May 2025 04:49:07 +0000
Message-ID: <404557.patch.9042474643c4@nixpkgs.nixlore.dev>
In-Reply-To: <404557@nixpkgs.nixlore.dev>
References: <404557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404557/commits/9042474643c43e82ca0ff155199a2fbf7af15fb6
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mne/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index 1cf7dcc1f19b..308e455b6cd4 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -7,6 +7,7 @@
   numpy,
   scipy,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-timeout,
   matplotlib,
   decorator,
@@ -41,10 +42,6 @@ buildPythonPackage rec {
   env.SETUPTOOLS_SCM_PRETEND_VERSION = stableVersion;
 
   postPatch = ''
-    substituteInPlace pyproject.toml  \
-      --replace-fail "--cov-report=" ""  \
-      --replace-fail "--cov-branch" ""
-
     substituteInPlace doc/conf.py \
       --replace-fail '"optipng"' '"${lib.getExe optipng}"'
     substituteInPlace mne/utils/config.py \
@@ -76,6 +73,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pytest-timeout
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
