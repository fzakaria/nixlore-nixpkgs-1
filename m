From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Mon, 14 Oct 2024 00:12:43 +0000
Message-ID: <345954.rc1798635719@nixpkgs.nixlore.dev>
In-Reply-To: <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.patch.31f260e2b7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1798635719
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    (lib.cmakeFeature "XRootD_VERSION_STRING" finalAttrs.version)
> +    (lib.cmakeBool "FORCE_ENABLED" true)
> +    (lib.cmakeBool "ENABLE_DAVIX" true)
> +    (lib.cmakeBool "ENABLE_FUSE" (!stdenv.hostPlatform.isDarwin)) # XRootD doesn't support MacFUSE
> +    (lib.cmakeBool "ENABLE_MACAROONS" false)
> +    (lib.cmakeBool "ENABLE_PYTHON" false) # built separately
> +    (lib.cmakeBool "ENABLE_SCITOKENS" true)
> +    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.doCheck)

```suggestion
    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
```

https://github.com/NixOS/nixpkgs/issues/272978
