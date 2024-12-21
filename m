From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-youtube: 0.9.6 -> 0.9.7
Date: Sat, 21 Dec 2024 04:45:27 +0000
Message-ID: <367003.patch.c35d8bd40a5f@nixpkgs.nixlore.dev>
In-Reply-To: <367003@nixpkgs.nixlore.dev>
References: <367003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367003/commits/c35d8bd40a5f4804142365691d3e536865558bb6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-youtube/default.nix | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
index 660a97ec891d..0496cc57a68d 100644
--- a/pkgs/development/python-modules/python-youtube/default.nix
+++ b/pkgs/development/python-modules/python-youtube/default.nix
@@ -7,30 +7,30 @@
   isodate,
   requests,
   requests-oauthlib,
+  pytest-cov-stub,
   pytestCheckHook,
   responses,
 }:
+
 buildPythonPackage rec {
   pname = "python-youtube";
-  version = "0.9.6";
-  format = "pyproject";
+  version = "0.9.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sns-sdks";
     repo = "python-youtube";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-IuVnXVe54D0g+7S+AuTGtBlwcmxHpkk1e9Vt8laEV2c=";
+    tag = "v${version}";
+    hash = "sha256-dK0le/7/hpavrHbk4DaXoIxPHUUJuWuxHIWMZKC4eSM=";
   };
 
-  postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace "--cov=pyyoutube" "" \
-      --replace "--cov-report xml" ""
-  '';
+  pythonRelaxDeps = [
+    "requests-oauthlib"
+  ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dataclasses-json
     isodate
     requests
@@ -42,13 +42,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     responses
+    pytest-cov-stub
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple Python wrapper around for YouTube Data API";
     homepage = "https://github.com/sns-sdks/python-youtube";
-    changelog = "https://github.com/sns-sdks/python-youtube/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ blaggacao ];
+    changelog = "https://github.com/sns-sdks/python-youtube/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blaggacao ];
   };
 }
