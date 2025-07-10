From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:37:39 +0000
Message-ID: <402019.rc2197618367@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197618367
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +}:
> +
> +let
> +  arch = builtins.elemAt (builtins.split "-" stdenv.hostPlatform.system) 0;
> +
> +  catch2_3WithSharedLibs = catch2_3.overrideAttrs (oldAttrs: {
> +    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
> +      "-DBUILD_SHARED_LIBS=ON"

This should be `stdenv.hostPlatform.isStatic`, not just always on. Also, consider using the helper for readability: 


```suggestion
      (lib.cmakeBool "BUILD_SHARED_LIBS" (!(stdenv.hostPlatform.isStatic))) 
```

Also, this seems like an oversight and you should feel free to add this to the actual `catch2_3` package.
