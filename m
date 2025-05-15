From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Thu, 15 May 2025 19:25:38 +0000
Message-ID: <398141.rc2091831651@nixpkgs.nixlore.dev>
In-Reply-To: <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2091831651
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -188,7 +202,51 @@ lib.makeExtensible (self: {
>      };
>    };
>  
> -  latest = self.lix_2_92;
> +  lix_2_93 = self.makeLixScope {

Both aarch64/x86_64-darwin are failing here and in the git package, but only the former is a regression from 2.92

It seems this is a repeat of https://github.com/NixOS/nixpkgs/pull/353576, as applying this diff fixed it:

```diff
diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 13f6d88828e6..635f52082140 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -254,7 +254,8 @@ stdenv.mkDerivation (finalAttrs: {
       # Enable LTO, since it improves eval performance a fair amount
       # LTO is disabled on:
       # - static builds (strange linkage errors)
-      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && (isLLVMOnly || stdenv.cc.isGNU)))
+      # - darwin builds (install test failures)
+      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isDarwin && (isLLVMOnly || stdenv.cc.isGNU)))
       (lib.mesonEnable "gc" true)
       (lib.mesonBool "enable-tests" true)
       (lib.mesonBool "enable-docs" enableDocumentation)
```
It might be best to keep this, as I'm unsure if it's UB from the test's code (from a quick look this seems unlikely) or the LTO-ized Lix binary. The only side effect it would have is retroactively disabling LTO on Lix 2.92 for Darwin (as that's the only place it's enabled currently) where tests do pass; though this might still be an issue for 2.92 and it just isn't being caught

Edit: reported upstream in https://git.lix.systems/lix-project/lix/issues/832
