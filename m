From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql: add outputCheck for llvmPackages.llvm.lib
Date: Sat, 05 Apr 2025 20:17:57 +0000
Message-ID: <396419.patch.fee40ecec28f@nixpkgs.nixlore.dev>
In-Reply-To: <396419@nixpkgs.nixlore.dev>
References: <396419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396419/commits/fee40ecec28fa451a1552bbcd6f522781ddbb266
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not leak into the out/lib outputs to keep the closure size
small.
---
 pkgs/servers/sql/postgresql/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 6130db6abb40..4e27f9ea3c70 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -188,6 +188,7 @@ let
             disallowedRequisites = [
               stdenv'.cc
               llvmPackages.llvm.out
+              llvmPackages.llvm.lib
             ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
           };
 
@@ -201,6 +202,7 @@ let
             disallowedRequisites = [
               stdenv'.cc
               llvmPackages.llvm.out
+              llvmPackages.llvm.lib
             ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
           };
 
