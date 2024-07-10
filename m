From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Wed, 10 Jul 2024 00:54:33 +0000
Message-ID: <324235.c2219244059@nixpkgs.nixlore.dev>
In-Reply-To: <324235@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2219244059
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I've fixed error you mentioned https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2205602781 with following patch:

```patch
diff --git pkgs/development/rocm-modules/6/default.nix pkgs/development/rocm-modules/6/default.nix
index 8badd3990d57..203883bbd8f7 100644
--- pkgs/development/rocm-modules/6/default.nix
+++ pkgs/development/rocm-modules/6/default.nix
@@ -17,7 +17,10 @@ let
   rocmUpdateScript = callPackage ./update.nix { };
 in rec {
   ## ROCm ##
-  llvm = recurseIntoAttrs (callPackage ./llvm/default.nix { inherit rocmUpdateScript rocm-device-libs rocm-runtime rocm-thunk clr; });
+  llvm = recurseIntoAttrs (callPackage ./llvm/default.nix {
+    inherit rocmUpdateScript rocm-device-libs rocm-runtime rocm-thunk clr;
+    inherit (python311Packages) callPackage;
+  });
 
   rocm-core = callPackage ./rocm-core {
     inherit rocmUpdateScript;
```
