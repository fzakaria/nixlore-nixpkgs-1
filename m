From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.httpx-oauth: init at 0.15.1
Date: Wed, 30 Oct 2024 00:03:57 +0000
Message-ID: <352231.patch.8926c56fe105@nixpkgs.nixlore.dev>
In-Reply-To: <352231@nixpkgs.nixlore.dev>
References: <352231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352231/commits/8926c56fe10552d24f0575db23af2dc3c819096a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-oauth/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx-oauth/default.nix

diff --git a/pkgs/development/python-modules/httpx-oauth/default.nix b/pkgs/development/python-modules/httpx-oauth/default.nix
new file mode 100644
index 000000000000..1be59926112d
--- /dev/null
+++ b/pkgs/development/python-modules/httpx-oauth/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fastapi,
+  fetchFromGitHub,
+  hatchling,
+  hatch-regex-commit,
+  httpx,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  respx,
+}:
+
+buildPythonPackage rec {
+  pname = "httpx-oauth";
+  version = "0.15.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frankie567";
+    repo = "httpx-oauth";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-f3X3kSw7elTScCA3bNggwXyyHORre6Xzup/D0kgn4DQ=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-regex-commit
+  ];
+
+  dependencies = [ httpx ];
+
+  nativeCheckInputs = [
+    fastapi
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    respx
+  ];
+
+  pythonImportsCheck = [ "httpx_oauth" ];
+
+  meta = with lib; {
+    description = "Async OAuth client using HTTPX";
+    homepage = "https://github.com/frankie567/httpx-oauth";
+    changelog = "https://github.com/frankie567/httpx-oauth/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7111bf884db..c2a63e143d11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5899,6 +5899,8 @@ self: super: with self; {
 
   httpx-ntlm = callPackage ../development/python-modules/httpx-ntlm { };
 
+  httpx-oauth = callPackage ../development/python-modules/httpx-oauth { };
+
   httpx-socks = callPackage ../development/python-modules/httpx-socks { };
 
   httpx-sse = callPackage ../development/python-modules/httpx-sse { };
