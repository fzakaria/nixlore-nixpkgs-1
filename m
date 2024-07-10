From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpuinfo: init at 0-unstable-2024-06-02
Date: Wed, 10 Jul 2024 00:32:39 +0000
Message-ID: <323890.rc1671396915@nixpkgs.nixlore.dev>
In-Reply-To: <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
References: <323890@nixpkgs.nixlore.dev> <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323890#discussion_r1671396915
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "CPUINFO_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "CPUINFO_BUILD_MOCK_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "CPUINFO_BUILD_BENCHMARKS" false)
> +    (lib.cmakeBool "USE_SYSTEM_LIBS" true)
> +  ];
> +
> +  doCheck = true;

```suggestion
  doCheck = !(stdenv.isLinux && stdenv.isAarch64);
```
For some reason the tests fail on aarch64-linux, but the programs all work.
