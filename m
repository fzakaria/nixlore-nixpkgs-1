From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starlette-compress: init at 0.16.0
Date: Tue, 27 May 2025 18:55:57 +0000
Message-ID: <411499.patch.0e64b8d5672d@nixpkgs.nixlore.dev>
In-Reply-To: <411499@nixpkgs.nixlore.dev>
References: <411499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411499/commits/0e64b8d5672da476fed52995e35c46156ce18d18
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../starlette-compress/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlette-compress/default.nix

diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
new file mode 100644
index 000000000000..970d665ae9a4
--- /dev/null
+++ b/pkgs/development/python-modules/starlette-compress/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  brotli,
+  brotlicffi,
+  starlette,
+  zstandard,
+  pytestCheckHook,
+  httpx,
+  trio,
+}:
+
+buildPythonPackage rec {
+  pname = "starlette-compress";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Zaczero";
+    repo = "starlette-compress";
+    tag = version;
+    hash = "sha256-VEVPbCGE4BQo/0t/P785TyMHZGSKCicV6H0LbBsv8uo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    brotli
+    brotlicffi
+    starlette
+    zstandard
+  ];
+
+  checkInputs = [
+    httpx
+    trio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "starlette_compress" ];
+
+  meta = {
+    description = "Compression middleware for Starlette - supporting ZStd, Brotli, and GZip";
+    homepage = "https://pypi.org/p/starlette-compress";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ wrvsrx ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ed1fa0480e..322f955fc066 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16726,6 +16726,8 @@ self: super: with self; {
 
   starlette-admin = callPackage ../development/python-modules/starlette-admin { };
 
+  starlette-compress = callPackage ../development/python-modules/starlette-compress { };
+
   starlette-context = callPackage ../development/python-modules/starlette-context { };
 
   starlette-wtf = callPackage ../development/python-modules/starlette-wtf { };
