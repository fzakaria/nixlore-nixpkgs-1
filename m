From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages.iconv, v8: fix build with clang 16
Date: Sun, 07 Jan 2024 22:10:41 +0000
Message-ID: <265307.rc1444081455@nixpkgs.nixlore.dev>
In-Reply-To: <265307.patch.cc4fcc147b64@nixpkgs.nixlore.dev>
References: <265307@nixpkgs.nixlore.dev> <265307.patch.cc4fcc147b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265307#discussion_r1444081455
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -42,6 +42,50 @@ rec {
> [...]
> +        ln -s '${stdenvCxxabi}' "$out"
> +        echo '${stdenvCxxabi}' > "$dev/nix-support/propagated-build-inputs"
> +        ln -s '${lib.getDev llvmCxxabi}/include' "$dev/include"
> +      '';
> +    in
> +    overrideCC stdenv (stdenv.cc.override {
> +      inherit libcxx;
> +      extraPackages = [ cxxabi pkgs.pkgsTargetTarget."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt ];

Does `pkgs.pkgsTargetTarget` work for you for any cross-cases? I tried `pkgsLLVM.asciidoc-full` and it fails the eval as:

```
nix build --no-link -f. pkgsLLVM.asciidoc-full
error:
       error: attribute 'llvmPackages_13' missing

       at pkgs/stdenv/adapters.nix:86:32:

           85|       inherit libcxx;
           86|       extraPackages = [ cxxabi pkgs.pkgsTargetTarget."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt ];
             |                                ^
           87|     });
```

It looks like `pkgsTargetTarget` is always empty for cross-compilers. On the contrast the following seems to work:

```diff
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -83,7 +83,10 @@ rec {
     in
     overrideCC stdenv (stdenv.cc.override {
       inherit libcxx;
-      extraPackages = [ cxxabi pkgs.pkgsTargetTarget."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt ];
+      extraPackages = [
+        cxxabi
+        pkgs.buildPackages.targetPackages."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt
+      ];
     });

   # Override the setup script of stdenv.  Useful for testing new
```
