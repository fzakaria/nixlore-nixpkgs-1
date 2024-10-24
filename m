From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.httpx-oauth: init at 0.15.1
Date: Thu, 24 Oct 2024 14:42:57 +0000
Message-ID: <350958.patch.7c81cf5a1e27@nixpkgs.nixlore.dev>
In-Reply-To: <350958@nixpkgs.nixlore.dev>
References: <350958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350958/commits/7c81cf5a1e27740fa89d8cb5e962e695721505af
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-oauth/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx-oauth/default.nix

diff --git a/pkgs/development/python-modules/httpx-oauth/default.nix b/pkgs/development/python-modules/httpx-oauth/default.nix
new file mode 100644
index 000000000000..cf89a3c3d3b9
--- /dev/null
+++ b/pkgs/development/python-modules/httpx-oauth/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch,
+  hatch-regex-commit,
+  httpx,
+  fastapi,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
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
+    rev = "v${version}";
+    hash = "sha256-f3X3kSw7elTScCA3bNggwXyyHORre6Xzup/D0kgn4DQ=";
+  };
+
+  build-system = [
+    hatch
+    hatch-regex-commit
+  ];
+
+  dependencies = [
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    fastapi
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    respx
+  ];
+
+  meta = with lib; {
+    description = "Async OAuth client using HTTPX";
+    homepage = "https://github.com/frankie567/httpx-oauth";
+    changelog = "https://github.com/frankie567/httpx-oauth/releases/tag/v${version}";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9d2cdbd1995..44c80366d814 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5869,6 +5869,8 @@ self: super: with self; {
 
   httpx-ntlm = callPackage ../development/python-modules/httpx-ntlm { };
 
+  httpx-oauth = callPackage ../development/python-modules/httpx-oauth { };
+
   httpx-socks = callPackage ../development/python-modules/httpx-socks { };
 
   httpx-sse = callPackage ../development/python-modules/httpx-sse { };
