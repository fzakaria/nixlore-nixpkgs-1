From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ruff-lsp: 0.0.60 -> 0.0.61
Date: Thu, 06 Feb 2025 22:52:12 +0000
Message-ID: <379942.patch.5aada8286b83@nixpkgs.nixlore.dev>
In-Reply-To: <379942@nixpkgs.nixlore.dev>
References: <379942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379942/commits/5aada8286b837e8a6e43cb8cfa4497993e0d4871
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ruff-lsp/compare/refs/tags/v0.0.60...v0.0.61

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.61
---
 pkgs/by-name/ru/ruff-lsp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix
index 7c65ab4336d8..e29469ca5c82 100644
--- a/pkgs/by-name/ru/ruff-lsp/package.nix
+++ b/pkgs/by-name/ru/ruff-lsp/package.nix
@@ -12,29 +12,29 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ruff-lsp";
-  version = "0.0.60";
+  version = "0.0.61";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "ruff-lsp";
     tag = "v${version}";
-    hash = "sha256-Qo2pzDjdlhIpKfldPbL9VsO1AaSc1bW5t1i1Nqu7alA=";
+    hash = "sha256-gyrmustYJAwjO7YbBl76f/IvcEy2ffb9Se7idcyxsYg=";
   };
 
   build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
+    lsprotocol
     packaging
     pygls
-    lsprotocol
     ruff
     typing-extensions
   ];
 
   nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
     pytest-asyncio
+    pytestCheckHook
     python-lsp-jsonrpc
     ruff
     versionCheckHook
