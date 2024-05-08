From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matugen: init at 2.2.0
Date: Wed, 08 May 2024 11:33:31 +0000
Message-ID: <309592.rc1593882116@nixpkgs.nixlore.dev>
In-Reply-To: <309592.patch.2a66d0227262@nixpkgs.nixlore.dev>
References: <309592@nixpkgs.nixlore.dev> <309592.patch.2a66d0227262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309592#discussion_r1593882116
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matugen/package.nix b/pkgs/by-name/ma/matugen/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-4VX7Rt+ftEH8nwg59eT7TsvHYUf8/euUmwh/JLc4rLc=";
> +  };
> +
> +  cargoHash = "sha256-axBdOzCUwseV2ltgarmIS3IOYLX3q3rXeA2y6y7aNFI=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

```suggestion
    darwin.apple_sdk.frameworks.SystemConfiguration
  ];
```

```
       >   = note: ld: framework not found SystemConfiguration
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `matugen` (bin "matugen") due to 1 previous error
       For full logs, run 'nix-store -l /nix/store/2w6n9hvxgl0vm81j1q09j34v7irjybzz-matugen-2.2.0.drv'.
```

I tried to build matugen in aarch64-darwin with nixpkgs-unstable(master), but it threw the above error. It's better to add `darwin.apple_sdk.frameworks.System` to buildInputs.
