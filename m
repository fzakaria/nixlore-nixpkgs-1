From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ruff-lsp: add nix-update-script and testVersion
Date: Fri, 16 Aug 2024 23:36:25 +0000
Message-ID: <335267.patch.bca6423391f7@nixpkgs.nixlore.dev>
In-Reply-To: <335267@nixpkgs.nixlore.dev>
References: <335267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335267/commits/bca6423391f79e68f859dd53bc9b9ae3cc94abe7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruff-lsp/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix
index 641ca522804b..c87b90ab5f5a 100644
--- a/pkgs/by-name/ru/ruff-lsp/package.nix
+++ b/pkgs/by-name/ru/ruff-lsp/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
-  stdenv,
   python3,
   fetchFromGitHub,
+  stdenv,
   ruff,
+  nix-update-script,
+  testers,
+  ruff-lsp,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -53,6 +56,11 @@ python3.pkgs.buildPythonApplication rec {
     "--unset PYTHONPATH"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = ruff-lsp; };
+  };
+
   meta = {
     changelog = "https://github.com/astral-sh/ruff-lsp/releases/tag/v${version}";
     description = "Language Server Protocol implementation for Ruff";
