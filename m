From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff-lsp: 0.0.55 -> 0.0.56
Date: Thu, 05 Sep 2024 16:43:38 +0000
Message-ID: <339848.patch.8189ad34e624@nixpkgs.nixlore.dev>
In-Reply-To: <339848@nixpkgs.nixlore.dev>
References: <339848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339848/commits/8189ad34e6248039a4c679ec3bc7bc2b1f7775cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ruff-lsp/compare/refs/tags/v0.0.55...v0.0.56

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.56
---
 pkgs/by-name/ru/ruff-lsp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix
index c87b90ab5f5a..e764b2300d92 100644
--- a/pkgs/by-name/ru/ruff-lsp/package.nix
+++ b/pkgs/by-name/ru/ruff-lsp/package.nix
@@ -1,9 +1,13 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
-  stdenv,
+
+  # nativeCheckInputs
   ruff,
+
+  # passthru
   nix-update-script,
   testers,
   ruff-lsp,
@@ -11,15 +15,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ruff-lsp";
-  version = "0.0.55";
+  version = "0.0.56";
   pyproject = true;
-  disabled = python3.pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "ruff-lsp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FFIZ8fDAPK03tnkjd2AUrz7iL8S9FziJQJKOxAisu48=";
+    hash = "sha256-L5bfGW5R9kDCK8zcFh+a/zquJefwKxOB0JdYDTyPFuQ=";
   };
 
   postPatch = ''
