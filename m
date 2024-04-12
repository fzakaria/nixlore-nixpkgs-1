From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pacu: refactor
Date: Fri, 12 Apr 2024 07:59:41 +0000
Message-ID: <303553.patch.ef4e2f85f1de@nixpkgs.nixlore.dev>
In-Reply-To: <303553@nixpkgs.nixlore.dev>
References: <303553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303553/commits/ef4e2f85f1dee5c4ac59f5b92dd3dc6301efa699
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacu/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pacu/package.nix b/pkgs/by-name/pa/pacu/package.nix
index b5513e94b0ef..71528524e447 100644
--- a/pkgs/by-name/pa/pacu/package.nix
+++ b/pkgs/by-name/pa/pacu/package.nix
@@ -31,12 +31,15 @@ in python.pkgs.buildPythonApplication rec {
     "urllib3"
   ];
 
-  nativeBuildInputs = with python.pkgs; [
+  build-system = with python.pkgs; [
     poetry-core
+  ];
+
+  nativeBuildInputs = with python.pkgs; [
     pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     awscli
   ] ++ (with python.pkgs; [
     awscli
