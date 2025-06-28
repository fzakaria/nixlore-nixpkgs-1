From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vectorcode: 0.6.12 -> 0.7.4
Date: Sat, 28 Jun 2025 14:30:27 +0000
Message-ID: <420770.patch.36c44da00537@nixpkgs.nixlore.dev>
In-Reply-To: <420770@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770/commits/36c44da00537c266345d91b67581e9f1c15c383a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Davidyz/VectorCode/compare/refs/tags/0.6.12...refs/tags/0.7.4

Changelog: https://github.com/Davidyz/VectorCode/releases/tag/0.7.4
---
 .../vim/plugins/non-generated/vectorcode-nvim/default.nix     | 4 ++++
 pkgs/by-name/ve/vectorcode/package.nix                        | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
index ac8e52fdfbbc..e928846098f7 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
@@ -27,6 +27,10 @@ vimUtils.buildVimPlugin {
     cp -r ../lua .
   '';
 
+  checkInputs = [
+    vimPlugins.codecompanion-nvim
+  ];
+
   meta = {
     description = "Index and navigate your code repository using vectorcode";
     homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";
diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index a54aac009134..f58cb9430cbb 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -92,14 +92,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "vectorcode";
-  version = "0.6.12";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Davidyz";
     repo = "VectorCode";
     tag = version;
-    hash = "sha256-7RI5F7r4yX3wqAuakdBvZOvDRWn8IHntU0fyTPIXjT4=";
+    hash = "sha256-N74XBQahUIj0rKJI0emtNvGlG9uYkeHqweppp8fUSLU=";
   };
 
   build-system = with python.pkgs; [
