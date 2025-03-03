From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 19:26:26 +0000
Message-ID: <367695.rc1978069118@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1978008418@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1978008418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978069118
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
> @@ -0,0 +1,171 @@
> [...]
> +    rev = "07339c738396ebeae57374771ded4dcf11bddf1e";
> +    hash = "sha256-EvEBxlOpQ71BF57VW79WBo/cdxAwTKFXFMiYKyGyyEs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    # Deliberately not using ninja
> +    # because we're jankily composing build outputs from multiple drvs
> +    # ninja won't believe they're up to date

```diff
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index cfdfc0c2b020..579fb645afec 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -2,6 +2,7 @@
   lib,
   clr,
   composable_kernel_base,
+  ninja,
 }:
 
 let
@@ -226,7 +227,10 @@ composable_kernel_base.overrideAttrs (
           touch -d "now +10 hours" "$rel_path"
         done
       done
+      echo "Running ninja -t restat"
+      ninja -t restat
     '';
+    nativeBuildInputs = old.nativeBuildInputs ++ [ ninja ];
     passthru = old.passthru // {
       parts = composable_kernel_parts;
     };
```

This is what I had to test without rebuilding all the parts that doesn't work.  Changing the touch not to be in the future doesn't help either.

From this ninja issue it looks like restat doesn't work for some other people: https://github.com/ninja-build/ninja/issues/1493#issuecomment-1214215602
