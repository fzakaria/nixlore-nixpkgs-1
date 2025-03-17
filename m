From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "coqPackages.jasmin: 2024.07.2 -> 2025.02.0"
Date: Mon, 17 Mar 2025 15:32:40 +0000
Message-ID: <390699.patch.19fc6f6e5d89@nixpkgs.nixlore.dev>
In-Reply-To: <390699@nixpkgs.nixlore.dev>
References: <390699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390699/commits/19fc6f6e5d89c5f0f8e43d809ec636c106d75f6a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a896c1b22789a4f75d39306fddbedfb33558edb7.
---
 pkgs/development/coq-modules/jasmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index 0f342475527a..6b143bbd8d51 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -17,11 +17,11 @@ mkCoqDerivation {
     with lib.versions;
     lib.switch [ coq.version mathcomp.version ] [
       { cases = [ (range "8.18" "8.20") (range "2.2" "2.3") ];
-        out = "2025.02.0"; }
+        out = "2024.07.2"; }
     ] null;
   releaseRev = v: "v${v}";
 
-  release."2025.02.0".sha256 = "sha256-Jlf0+VPuYWXdWyKHKHSp7h/HuCCp4VkcrgDAmh7pi5s=";
+  release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
 
   propagatedBuildInputs = [
     mathcomp-algebra-tactics
