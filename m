From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Netgen: init at 6.2.2405
Date: Fri, 15 Nov 2024 14:22:44 +0000
Message-ID: <355445.rc1843905850@nixpkgs.nixlore.dev>
In-Reply-To: <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
References: <355445@nixpkgs.nixlore.dev> <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355445#discussion_r1843905850
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +    (lib.cmakeBool "PREFER_SYSTEM_PYBIND11" true)
> +    (lib.cmakeBool "BUILD_STUB_FILES" true)
> +    (lib.cmakeBool "USE_SUPERBUILD" false) # use system packages
> +    (lib.cmakeBool "USE_NATIVE_ARCH" false)
> +    (lib.cmakeBool "USE_JPEG" true)
> +    (lib.cmakeBool "USE_MPEG" true)
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
> +    (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doInstallCheck)

```suggestion
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
    (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
```

Unit tests are not `installCheck`?
