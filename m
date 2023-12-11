From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: fix hint allowNonSourcePredicate for python packages
Date: Mon, 11 Dec 2023 00:34:54 +0000
Message-ID: <273449.patch.152175a9f2eb@nixpkgs.nixlore.dev>
In-Reply-To: <273449@nixpkgs.nixlore.dev>
References: <273449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273449/commits/152175a9f2eb2bc1ac4982c16cdc3ec9520c111c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit the following was displayed which does not work:

Alternatively you can configure a predicate to allow specific packages:
  { nixpkgs.config.allowNonSourcePredicate = pkg: builtins.elem (lib.getName pkg) [
      "python3.11-home-assistant-chip-core-2023.10.2"
    ];
  }

because lib.getName python3.pkgs.home-assistant-chip-core returns
home-assistant-chip-core, not the string shown in the hint.
---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index f2d9233b6fdd..8359920712dd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -169,7 +169,7 @@ let
     ''
 
       Alternatively you can configure a predicate to allow specific packages:
-        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) [
+        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem pkg.name [
             "${getName attrs}"
           ];
         }
