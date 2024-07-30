From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 17:51:33 +0000
Message-ID: <330917.rc1697356059@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1697091935@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1697091935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1697356059
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -401,7 +413,7 @@ in {
>  
>      lkrg = callPackage ../os-specific/linux/lkrg {};
>  
> -    v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
> +    v4l2loopback = if !isCachyMain then callPackage ../os-specific/linux/v4l2loopback { } else null;

```diff
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index a270e6c944b5..5ea8f2f6c988 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -231,7 +231,7 @@ kernel.overrideAttrs (finalAttrs: previousAttrs: {
 
   passthru = previousAttrs.passthru or { } // basicArgs // {
     features = kernelFeatures;
-    inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre;
+    inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isCachy isCachyMain isZen isHardened isLibre;
     isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
 
     # Adds dependencies needed to edit the config:
```
