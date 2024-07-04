From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpuinfo: init at 0-unstable-2024-06-02
Date: Thu, 04 Jul 2024 11:16:49 +0000
Message-ID: <323890.rc1665559420@nixpkgs.nixlore.dev>
In-Reply-To: <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
References: <323890@nixpkgs.nixlore.dev> <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323890#discussion_r1665559420
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtest
> +    gbenchmark
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_GOOGLETEST=1"
> +    "-DUSE_SYSTEM_GOOGLEBENCHMARK=1"
> +  ];

```suggestion
    (lib.cmakeBool "CPUINFO_BUILD_BENCHMARKS" false)
  ];
```
I don't think we need to execute a benchmark when we package.
https://github.com/pytorch/cpuinfo/blob/05332fd802d9109a2a151ec32154b107c1e5caf9/CMakeLists.txt#L24
