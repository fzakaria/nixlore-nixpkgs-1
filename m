From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `hardware.sane.dsseries.enable` prompts for wrong package name for unfree predicate
Date: Wed, 10 Apr 2024 15:11:14 +0000
Message-ID: <303116.c2047819921@nixpkgs.nixlore.dev>
In-Reply-To: <303116@nixpkgs.nixlore.dev>
References: <303116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303116#issuecomment-2047819921
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. `allowInsecureDefaultPredicate` uses the local `getName`, so `config.permittedInsecurePackages` _should_ include the version, and the error message there is correct.

I suspect it'd be enough to change templated `remediate_predicate` string as:

```patch
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index bcb2ca249..a61f3e1ae 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -189,7 +189,7 @@ let
 
       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) [
-            "${getName attrs}"
+            "${lib.getName attrs}"
           ];
         }
     '';
```
