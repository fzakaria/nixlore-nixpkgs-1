From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.1.04160940 -> 0.1.2504161510, add `versionCheckHook`
Date: Thu, 17 Apr 2025 09:08:50 +0000
Message-ID: <399423.patch.d21b227d3bf3@nixpkgs.nixlore.dev>
In-Reply-To: <399423@nixpkgs.nixlore.dev>
References: <399423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399423/commits/d21b227d3bf3bea27dc6f674efe14b059760f797
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 0722fd537422..2f35a543ccd3 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -2,22 +2,26 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildNpmPackage rec {
   pname = "codex";
-  version = "0.1.04160940"; # from codex-cli/package.json
+  version = "0.1.2504161510"; # from codex-cli/package.json
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
-    rev = "e8afebac157f2069fc7ae0e33fb44c85ebf48892";
-    hash = "sha256-FW03PSmeyJPDPpWw4XEqKZQqEwjOV2VFVQWXmXBevYU=";
+    rev = "b0ccca555685b1534a0028cb7bfdcad8fe2e477a";
+    hash = "sha256-WTnP6HZfrMjUoUZL635cngpfvvjrA2Zvm74T2627GwA=";
   };
 
   sourceRoot = "${src.name}/codex-cli";
 
-  npmDepsHash = "sha256-QdfO/p8oQnwIANeNRD0vD55v5lc9dHeaScpnpLqWdxc=";
+  npmDepsHash = "sha256-riVXC7T9zgUBUazH5Wq7+MjU1FepLkp9kHLSq+ZVqbs=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Lightweight coding agent that runs in your terminal";
