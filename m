From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sun, 10 Nov 2024 11:31:48 +0000
Message-ID: <346040.rc1835668251@nixpkgs.nixlore.dev>
In-Reply-To: <346040.r2425735613@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev> <346040.r2425735613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835668251
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    [
> +      cmake
> +      python3
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ gcc ]
> +    ++ lib.optionals (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isDarwin) [
> +      llvmPackages.libclang
> +    ];

These should not be needed, as they are already provided by Nixpkgs' `stdenv`. I tried building this package on `x86_64-linux` and `aarch64-darwin` without these and it worked just fine.

```suggestion
  nativeBuildInputs = [
    cmake
    python3
  ];
```
