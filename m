From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add missing mlPlugin
Date: Sat, 18 Jan 2025 13:15:48 +0000
Message-ID: <374801.patch.bc0b8af04a41@nixpkgs.nixlore.dev>
In-Reply-To: <374801@nixpkgs.nixlore.dev>
References: <374801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374801/commits/bc0b8af04a41ac4ff4359fcc2f9444809cd919e6
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They now seem necessary with Coq master (future Rocq 9.0),
maybe linked to the now mandatory use of ocamlfind to load plugins.
---
 pkgs/development/coq-modules/CoLoR/default.nix        | 2 ++
 pkgs/development/coq-modules/coqprime/default.nix     | 2 ++
 pkgs/development/coq-modules/corn/default.nix         | 2 ++
 pkgs/development/coq-modules/math-classes/default.nix | 2 ++
 4 files changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/CoLoR/default.nix b/pkgs/development/coq-modules/CoLoR/default.nix
index 3576fbe17270..3677f65625bb 100644
--- a/pkgs/development/coq-modules/CoLoR/default.nix
+++ b/pkgs/development/coq-modules/CoLoR/default.nix
@@ -47,6 +47,8 @@ mkCoqDerivation {
   release."1.4.0".rev = "168c6b86c7d3f87ee51791f795a8828b1521589a";
   release."1.4.0".sha256 = "1d2whsgs3kcg5wgampd6yaqagcpmzhgb6a0hp6qn4lbimck5dfmm";
 
+  mlPlugin = true;  /* uses coq-bignums.plugin */
+
   propagatedBuildInputs = [ bignums ];
   enableParallelBuilding = false;
 
diff --git a/pkgs/development/coq-modules/coqprime/default.nix b/pkgs/development/coq-modules/coqprime/default.nix
index 1373a05b00ec..16d89a49d412 100644
--- a/pkgs/development/coq-modules/coqprime/default.nix
+++ b/pkgs/development/coq-modules/coqprime/default.nix
@@ -46,6 +46,8 @@ mkCoqDerivation {
   release."8.7.2".sha256 = "15zlcrx06qqxjy3nhh22wzy0rb4npc8l4nx2bbsfsvrisbq1qb7k";
   releaseRev = v: "v${v}";
 
+  mlPlugin = true;  /* uses coq-bignums.plugin */
+
   propagatedBuildInputs = [ bignums ];
 
   meta = with lib; {
diff --git a/pkgs/development/coq-modules/corn/default.nix b/pkgs/development/coq-modules/corn/default.nix
index 9689d4d5eaf2..d23217086622 100644
--- a/pkgs/development/coq-modules/corn/default.nix
+++ b/pkgs/development/coq-modules/corn/default.nix
@@ -46,6 +46,8 @@ mkCoqDerivation rec {
   configureScript = "./configure.sh";
   dontAddPrefix = true;
 
+  mlPlugin = true;  /* uses coq-bignums.plugin */
+
   propagatedBuildInputs = [
     bignums
     math-classes
diff --git a/pkgs/development/coq-modules/math-classes/default.nix b/pkgs/development/coq-modules/math-classes/default.nix
index 246ac5c617ab..292b5fa5fdc3 100644
--- a/pkgs/development/coq-modules/math-classes/default.nix
+++ b/pkgs/development/coq-modules/math-classes/default.nix
@@ -37,6 +37,8 @@ mkCoqDerivation {
   release."8.18.0".sha256 = "sha256-0WwPss8+Vr37zX616xeuS4TvtImtSbToFQkQostIjO8=";
   release."8.19.0".sha256 = "sha256-rsV96W9MPFi/DKsepNPm1QnC2DMemio+uALIgzVYw0w=";
 
+  mlPlugin = true;  /* uses coq-bignums.plugin */
+
   propagatedBuildInputs = [ bignums ];
 
   meta = {
