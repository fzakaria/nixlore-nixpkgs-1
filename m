From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages: restor recurseIntoAttrs
Date: Fri, 26 Jul 2024 15:55:25 +0000
Message-ID: <330205.patch.852453aae1e7@nixpkgs.nixlore.dev>
In-Reply-To: <330205@nixpkgs.nixlore.dev>
References: <330205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330205/commits/852453aae1e7d25257b4b817b9a82ea3f600705b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 0213840 ("pythonPackages: move __attrsFailEvaluation to allo...")
---
 pkgs/top-level/coq-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index b5fdb99b5334..ef32cb685255 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -219,6 +219,6 @@ in rec {
   coqPackages_8_19 = mkCoqPackages coq_8_19;
   coqPackages_8_20 = mkCoqPackages coq_8_20;
 
-  coqPackages = coqPackages_8_19;
+  coqPackages = recurseIntoAttrs coqPackages_8_19;
   coq = coqPackages.coq;
 }
