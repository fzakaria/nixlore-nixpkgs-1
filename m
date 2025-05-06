From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna: 4.2.1 -> 4.3.0
Date: Tue, 06 May 2025 04:57:29 +0000
Message-ID: <404558.patch.3716329d6b19@nixpkgs.nixlore.dev>
In-Reply-To: <404558@nixpkgs.nixlore.dev>
References: <404558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404558/commits/3716329d6b196b2020f2541079ba392763b52ed1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/optuna/optuna/releases/tag/v4.3.0
---
 pkgs/development/python-modules/optuna/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 32ed3ccd3d5e..2d968cf7aecd 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage rec {
   pname = "optuna";
-  version = "4.2.1";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optuna";
     repo = "optuna";
     tag = "v${version}";
-    hash = "sha256-WLrdHrdfCtCZMW2J375N8vmod7FcKCMwQPGKicRA878=";
+    hash = "sha256-itveI4MGslOEvV+ILDE23k6DwcxyXMa2kyoAFWOakZc=";
   };
 
   build-system = [
@@ -140,10 +140,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "optuna" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Hyperparameter optimization framework";
     homepage = "https://optuna.org/";
-    changelog = "https://github.com/optuna/optuna/releases/tag/${version}";
+    changelog = "https://github.com/optuna/optuna/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "optuna";
