From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.biopython: create home before testing
Date: Sat, 13 Jan 2024 16:28:44 +0000
Message-ID: <280763.patch.56f6323e3d21@nixpkgs.nixlore.dev>
In-Reply-To: <280763@nixpkgs.nixlore.dev>
References: <280763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280763/commits/56f6323e3d2191ae61da9add1c4135f5a24ab702
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biopython/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 96470da22491..2ec814f56aef 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
+    export HOME=$(mktemp -d)
     cd Tests
     python run_tests.py --offline
 
