From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve: init at 0.6.1-unstable-2025-01-06
Date: Fri, 20 Dec 2024 14:45:17 +0000
Message-ID: <331070.rc1894026839@nixpkgs.nixlore.dev>
In-Reply-To: <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
References: <331070@nixpkgs.nixlore.dev> <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331070#discussion_r1894026839
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve/package.nix b/pkgs/by-name/si/sieve/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +  npmBuildScript = "gulp";
> +  npmBuildFlags = "app:package";
> +
> +  nativeBuildInputs =
> +    lib.optionals stdenv.isLinux [ copyDesktopItems ]
> +    ++ lib.optionals stdenv.isDarwin [ xcbuild ];

It's better to use `stdenv.hostPlatform` instead (see https://github.com/NixOS/nixpkgs/pull/341407)

```suggestion
  nativeBuildInputs =
    lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
```
