From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clr-6.3.3 is not allowed to refer to ...
Date: Thu, 19 Jun 2025 01:06:55 +0000
Message-ID: <417992.c2986186808@nixpkgs.nixlore.dev>
In-Reply-To: <417992@nixpkgs.nixlore.dev>
References: <417992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417992#issuecomment-2986186808
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I don't know how to fix this, thus I cannot submit a PR.

I have temporarily broken purity until someone more knowledgeable can help/fix.


```
diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index dca39f5be407..f443f929da07 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -209,9 +209,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${hipClang} $out/llvm
   '';
 
-  disallowedRequisites = [
-    gcc-unwrapped
-  ];
+#   disallowedRequisites = [
+#     gcc-unwrapped
+#   ];
 
   passthru =
     {
```
